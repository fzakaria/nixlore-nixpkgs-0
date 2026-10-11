From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sail: 0.7.1 -> 0.7.2
Date: Sun, 11 Oct 2026 14:57:40 +0000
Message-ID: <569298.rc4242021577@nixpkgs.nixlore.dev>
In-Reply-To: <569298.patch.6b7416ab6d6a@nixpkgs.nixlore.dev>
References: <569298@nixpkgs.nixlore.dev> <569298.patch.6b7416ab6d6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569298#discussion_r4242021577
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysail/default.nix b/pkgs/development/python-modules/pysail/default.nix
> @@ -13,19 +13,19 @@
>  
>  buildPythonPackage (finalAttrs: {
>    pname = "pysail";
> -  version = "0.7.1";

Curious: If you want to keep these in sync, wouldn't it make sense to inherit version, src and cargoDeps from sail? Then you get guaranteed synchronization. (If so, make sure to drop the update script here and set a tag for nixpkgs-update to ignore this derivation.)
