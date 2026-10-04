From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opendal: 0.46.0 -> 0.47.12
Date: Sun, 04 Oct 2026 20:06:59 +0000
Message-ID: <567447.rc4179123982@nixpkgs.nixlore.dev>
In-Reply-To: <567447.patch.9cb1d67afa75@nixpkgs.nixlore.dev>
References: <567447@nixpkgs.nixlore.dev> <567447.patch.9cb1d67afa75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567447#discussion_r4179123982
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opendal/default.nix b/pkgs/development/python-modules/opendal/default.nix
> @@ -11,14 +11,15 @@
>  }:
>  buildPythonPackage (finalAttrs: {
>    pname = "opendal";
> -  version = "0.46.0";
> +  version = "0.47.10";

This should be `0.59.3`, right?
