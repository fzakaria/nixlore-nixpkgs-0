From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grooveauthor: init at 1.1.3
Date: Tue, 16 Sep 2025 17:44:14 +0000
Message-ID: <443511.rc2353218253@nixpkgs.nixlore.dev>
In-Reply-To: <443511.r3231026074@nixpkgs.nixlore.dev>
References: <443511@nixpkgs.nixlore.dev> <443511.r3231026074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443511#discussion_r2353218253
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grooveauthor-bin/package.nix b/pkgs/by-name/gr/grooveauthor-bin/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +      }"
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "GrooveAuthor is an editor for authoring StepMania charts";
> +    homepage = "https://github.com/PerryAsleep/GrooveAuthor";
> +    license = lib.licenses.mit;

If you have not, pleas go through each dependent file and ensure their licenses are added. There are many dependencies that are vendored in this tarball so I'm sure there is more than just MIT licensing going on.
