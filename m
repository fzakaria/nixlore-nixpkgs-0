From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: refactor meta section, hardcode pname, switch to finalAttrs
Date: Thu, 12 Feb 2026 22:50:59 +0000
Message-ID: <442924.rc2801427641@nixpkgs.nixlore.dev>
In-Reply-To: <442924.patch.09d963e5482f@nixpkgs.nixlore.dev>
References: <442924@nixpkgs.nixlore.dev> <442924.patch.09d963e5482f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442924#discussion_r2801427641
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/akkoma/package.nix b/pkgs/by-name/ak/akkoma/package.nix
> @@ -47,7 +47,7 @@ beamPackages.mixRelease rec {
>    ];
>  
>    mixFodDeps = beamPackages.fetchMixDeps {
> -    pname = "mix-deps-${pname}";
> +    pname = "mix-deps-akkoma";

Perhaps the nixpkgs reference manual should also be adapted accordingly: https://nixos.org/manual/nixpkgs/unstable/#fixed-output-derivation
