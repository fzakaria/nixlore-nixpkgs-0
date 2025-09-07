From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anubis: 1.21.3 -> 1.22.0
Date: Sun, 07 Sep 2025 23:43:13 +0000
Message-ID: <441060.rc2328895395@nixpkgs.nixlore.dev>
In-Reply-To: <441060.patch.bddbd100085a@nixpkgs.nixlore.dev>
References: <441060@nixpkgs.nixlore.dev> <441060.patch.bddbd100085a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441060#discussion_r2328895395
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anubis/package.nix b/pkgs/by-name/an/anubis/package.nix
> @@ -13,38 +13,56 @@
> [...]
> +    postPatch = ''
> +      patchShebangs ./web/build.sh ./lib/challenge/preact/build.sh
> +    '';
>  
>      buildPhase = ''
>        runHook preBuild
> +
> +      ./web/build.sh && ./lib/challenge/preact/build.sh

Those commands should be in two lines
