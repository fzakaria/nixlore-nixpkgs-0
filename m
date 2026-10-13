From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.amqp: 5.4.0 -> 5.4.1
Date: Tue, 13 Oct 2026 19:48:16 +0000
Message-ID: <573499.rc4263269502@nixpkgs.nixlore.dev>
In-Reply-To: <573499.patch.d547587412fb@nixpkgs.nixlore.dev>
References: <573499@nixpkgs.nixlore.dev> <573499.patch.d547587412fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573499#discussion_r4263269502
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amqp/default.nix b/pkgs/development/python-modules/amqp/default.nix
> @@ -5,20 +5,23 @@
> [...]
>    pname = "amqp";
> -  version = "5.4.0";
> -  format = "setuptools";
> +  version = "5.4.1";
> +  pyproject = true;
>  
>    src = fetchPypi {
>      inherit pname version;

Use finalAttrs.
