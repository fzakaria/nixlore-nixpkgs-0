From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixtamal: split into two outputs (bin/lib)
Date: Thu, 19 Mar 2026 07:47:33 +0000
Message-ID: <500843.rc2958379944@nixpkgs.nixlore.dev>
In-Reply-To: <500843.rc2951211444@nixpkgs.nixlore.dev>
References: <500843@nixpkgs.nixlore.dev> <500843.rc2951211444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500843#discussion_r2958379944
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixtamal/package.nix b/pkgs/by-name/ni/nixtamal/package.nix
> @@ -82,10 +100,11 @@ ocamlPackages.buildDunePackage (finalAttrs: {
>          nix-prefetch-pijul
>        ]
>      }
> +    runHook postInstall

nvm… this moved from `postInstall` to `installPhase`
