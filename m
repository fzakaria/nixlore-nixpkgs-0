From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.linode-api: remove
Date: Sun, 22 Nov 2026 09:10:34 +0000
Message-ID: <591465.rc4657470090@nixpkgs.nixlore.dev>
In-Reply-To: <591465.patch.fd26368a96a5@nixpkgs.nixlore.dev>
References: <591465@nixpkgs.nixlore.dev> <591465.patch.fd26368a96a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591465#discussion_r4657470090
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/linode-api/default.nix b/pkgs/development/python-modules/linode-api/default.nix
> @@ -12,7 +12,7 @@
>  }:
>  
>  buildPythonPackage rec {
> -  pname = "linode-api";
> +  pname = "linode-api4";
>    version = "5.46.0";

`linode-api` seems to be at [0.9.0](https://pypi.org/project/linode-api/) not 5.46.0 which is a [linode-api4](https://pypi.org/project/linode-api4/) release.
