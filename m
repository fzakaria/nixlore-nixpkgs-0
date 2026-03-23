From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Mon, 23 Mar 2026 01:34:28 +0000
Message-ID: <494583.rc2972448676@nixpkgs.nixlore.dev>
In-Reply-To: <494583.patch.3828d1e9ba63@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev> <494583.patch.3828d1e9ba63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#discussion_r2972448676
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/src.nix b/pkgs/by-name/ce/ceph/src.nix
> @@ -0,0 +1,45 @@
> +{
> +  stdenvNoCC,
> +  fetchpatch2,
> +  fetchurl,
> +}:
> +
> +stdenvNoCC.mkDerivation (final: {

(Nit) Couldn't this be simpler with a `pkgs.applyPatches`? It's not in the reference manual, but it exists at https://github.com/NixOS/nixpkgs/blob/8a43efe65f2c156fce8348e89931da29d15e186e/pkgs/build-support/trivial-builders/default.nix#L990
