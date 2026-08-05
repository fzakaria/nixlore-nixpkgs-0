From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.spinners: migrate to pyproject
Date: Wed, 05 Aug 2026 10:26:59 +0000
Message-ID: <549190.rc3719816582@nixpkgs.nixlore.dev>
In-Reply-To: <549190.rc3715539036@nixpkgs.nixlore.dev>
References: <549190@nixpkgs.nixlore.dev> <549190.rc3715539036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549190#discussion_r3719816582
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spinners/default.nix b/pkgs/development/python-modules/spinners/default.nix
> @@ -2,18 +2,24 @@
> [...]
> +
> +  __structuredAttrs = true;
>  
>    src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "0zz2z6dpdjdq5z8m8w8dfi8by0ih1zrdq0caxm1anwhxg2saxdhy";
> +    pname = "spinners";
> +    inherit (finalAttrs) version;

- https://github.com/NixOS/nixpkgs/issues/277994
