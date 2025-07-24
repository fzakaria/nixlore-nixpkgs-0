From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Update OpenStack clients
Date: Thu, 24 Jul 2025 19:55:57 +0000
Message-ID: <427857.rc2229451664@nixpkgs.nixlore.dev>
In-Reply-To: <427857.rc2228063539@nixpkgs.nixlore.dev>
References: <427857@nixpkgs.nixlore.dev> <427857.rc2228063539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427857#discussion_r2229451664
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/os-client-config/default.nix b/pkgs/development/python-modules/os-client-config/default.nix
> @@ -18,31 +17,26 @@
> [...]
> -  patches = [
> -    # Fix compatibility with openstacksdk 4.5.0
> -    (fetchpatch {
> -      url = "https://github.com/openstack/os-client-config/commit/46bc2deb4c6762dc1dd674686283eb3fa4c1d5e6.patch";
> -      hash = "sha256-wZdwCbgrRg0mxs542zjWAlXn0PzCotlbZaEyinYKwb4=";
> -    })
> +  build-system = [
> +    pbr

Indeed, fixed. Thanks for the review!
