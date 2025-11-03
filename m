From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.0.25 -> 1.0.35 (built from source)
Date: Mon, 03 Nov 2025 10:29:34 +0000
Message-ID: <457816.rc2486005028@nixpkgs.nixlore.dev>
In-Reply-To: <457816.rc2485981423@nixpkgs.nixlore.dev>
References: <457816@nixpkgs.nixlore.dev> <457816.rc2485981423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457816#discussion_r2486005028
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -1,98 +1,173 @@
> [...]
> +
> +      runHook postBuild
> +    '';
> +
> +    installPhase = ''
> +      runHook preInstall
> +
> +      cp -R . $out

What do you mean? Isn't install for single files only. Here, I copy the whole source tree.
