From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dtach: 0.9 -> 0.9-unstable-2025-06-20 (and adopt)
Date: Tue, 21 Jul 2026 17:09:08 +0000
Message-ID: <491583.rc3624156836@nixpkgs.nixlore.dev>
In-Reply-To: <491583.patch.8e835a0e13e9@nixpkgs.nixlore.dev>
References: <491583@nixpkgs.nixlore.dev> <491583.patch.8e835a0e13e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491583#discussion_r3624156836
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dtach/package.nix b/pkgs/by-name/dt/dtach/package.nix
> @@ -1,31 +1,31 @@
> [...]
> +  unstableGitUpdater,
>  }:
>  
> -stdenv.mkDerivation (finalAttrs: {
> +stdenv.mkDerivation {
>    pname = "dtach";
> -  version = "0.9";
> +  version = "0-unstable-2025-06-20";

https://github.com/crigler/dtach/tags still shows 0.9 as a version, if you want to upgrade to a unstable version, the version would be `0.9-unstable-2025-06-20`, not `0-unstable-2025-06-20`, since `0` is only used when upstream doesn't have any published releases.
