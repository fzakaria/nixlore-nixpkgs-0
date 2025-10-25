From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: fix build with Qt 6.10
Date: Sat, 25 Oct 2025 23:08:13 +0000
Message-ID: <455600.rc2463119833@nixpkgs.nixlore.dev>
In-Reply-To: <455600.patch.c7db3c41e6a6@nixpkgs.nixlore.dev>
References: <455600@nixpkgs.nixlore.dev> <455600.patch.c7db3c41e6a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455600#discussion_r2463119833
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmw/package.nix b/pkgs/by-name/op/openmw/package.nix
> @@ -85,6 +85,12 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-Eyjn3jPpo0d7XENg0Ea/3MN60lZBSUAMkz1UtTiIP80=";
>    };
>  
> +  patches = [
> +    # https://gitlab.com/OpenMW/openmw/-/merge_requests/4941

Since the patch is upstream, any chance we can `fetchpatch` it?
