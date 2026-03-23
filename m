From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Mon, 23 Mar 2026 04:38:19 +0000
Message-ID: <494583.rc2972787991@nixpkgs.nixlore.dev>
In-Reply-To: <494583.rc2972448676@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev> <494583.rc2972448676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#discussion_r2972787991
X-GitHub-Login: benaryorg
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

> (Nit) Couldn't this be simpler with a `pkgs.applyPatches`? It's not in the reference manual, but it exists at

Thank you so much for that nit, I will proceed to plug that into a number of places that I've previously used a *stdenv* derivation for!
Provided the tests pass and everything, sure, I'll take it no questions asked.

*Edit*: leaving the comment unresolved until I get around to push the change incl. the (potential) scope changes.
