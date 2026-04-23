From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nbconvert: 7.16.6 -> 7.17.1
Date: Thu, 23 Apr 2026 00:03:30 +0000
Message-ID: <512543.rc3127513121@nixpkgs.nixlore.dev>
In-Reply-To: <512543.rc3127174836@nixpkgs.nixlore.dev>
References: <512543@nixpkgs.nixlore.dev> <512543.rc3127174836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512543#discussion_r3127513121
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbconvert/default.nix b/pkgs/development/python-modules/nbconvert/default.nix
> @@ -23,21 +22,14 @@
>    pytestCheckHook,
>  }:
>  
> -let
> -  # see https://github.com/jupyter/nbconvert/issues/1896
> -  style-css = fetchurl {

Maybe a separate PR then? If it causes a breakage or something we wouldn't want to have to revert this security fix. Just my two cents though.
