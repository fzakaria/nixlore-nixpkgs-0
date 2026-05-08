From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-feature-combinations: init at 0.0.52
Date: Fri, 08 May 2026 21:13:40 +0000
Message-ID: <518134.rc3211386011@nixpkgs.nixlore.dev>
In-Reply-To: <518134.rc3210604753@nixpkgs.nixlore.dev>
References: <518134@nixpkgs.nixlore.dev> <518134.rc3210604753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518134#discussion_r3211386011
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-feature-combinations/package.nix b/pkgs/by-name/ca/cargo-feature-combinations/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Cargo plugin to run commands against all combinations of features";
> +    homepage = "https://github.com/romnn/cargo-feature-combinations";
> +    license = lib.licenses.mit;
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];

not "not preferable", just redundant
