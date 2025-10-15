From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensoldat: unstable-2022-07-02 -> unstable-2024-04-21
Date: Wed, 15 Oct 2025 21:31:02 +0000
Message-ID: <452334.rc2434010521@nixpkgs.nixlore.dev>
In-Reply-To: <452334.patch.eb9864bdd0ff@nixpkgs.nixlore.dev>
References: <452334@nixpkgs.nixlore.dev> <452334.patch.eb9864bdd0ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452334#discussion_r2434010521
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensoldat/package.nix b/pkgs/by-name/op/opensoldat/package.nix
> @@ -84,13 +94,18 @@ stdenv.mkDerivation rec {
>    # TODO(@sternenseemann): set proper rpath via cmake, so we don't need autoPatchelfHook
>    runtimeDependencies = [ xorg.libX11 ];
>  
> +  patches = [
> +    ./cmake_min_req.patch
> +    ./build_gns.patch

Can you submit these patches as PRs upstream and link them here as well?
