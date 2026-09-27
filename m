From: "akirak" <akirak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.capnp-rpc{,-net,-unix}: init at 2.1.2
Date: Sun, 27 Sep 2026 09:33:01 +0000
Message-ID: <565838.rc4114830568@nixpkgs.nixlore.dev>
In-Reply-To: <565838.rc4114510832@nixpkgs.nixlore.dev>
References: <565838@nixpkgs.nixlore.dev> <565838.rc4114510832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565838#discussion_r4114830568
X-GitHub-Login: akirak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/capnp-rpc/net.nix b/pkgs/development/ocaml-modules/capnp-rpc/net.nix
> @@ -0,0 +1,58 @@
> [...]
> +buildDunePackage (finalAttrs: {
> +  pname = "capnp-rpc-net";
> +
> +  minimalOCamlVersion = "5.2";
> +
> +  inherit (capnp-rpc) src version;
> +
> +  postPatch = ''

The required fix has been already applied in the upstream, but it's not been released yet. Updated to `2.1.2-unstable-2026-09-13`.
