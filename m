From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrootd: 5.8.1 -> 5.8.4
Date: Thu, 28 Aug 2025 05:45:56 +0000
Message-ID: <437710.rc2306244502@nixpkgs.nixlore.dev>
In-Reply-To: <437710.rc2306233588@nixpkgs.nixlore.dev>
References: <437710@nixpkgs.nixlore.dev> <437710.rc2306233588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437710#discussion_r2306244502
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rucio/default.nix b/pkgs/development/python-modules/rucio/default.nix
> @@ -25,50 +27,64 @@
> [...]
>      tag = version;
> -    hash = "sha256-PZ6g/ILs1ed+lxcH2GyV1YJyJqLgYb5/xQ31OXiXnBU=";
> +    hash = "sha256-/uA1PfP5K/Z22QcqQKez70dQJ4lTOLiQHQwEi1mkLPo=";
>    };
> +in
> +buildPythonPackage {
> +  pname = "rucio";
> +  inherit version src;

Using rec doesn’t seem like a very good practice. If needed, I’m willing to rewrite it with rec.
