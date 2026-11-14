From: "colinxu2020" <colinxu2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] treewide: fix licenses
Date: Sat, 14 Nov 2026 02:41:37 +0000
Message-ID: <587622.rc4571008891@nixpkgs.nixlore.dev>
In-Reply-To: <587622.rc4566280985@nixpkgs.nixlore.dev>
References: <587622@nixpkgs.nixlore.dev> <587622.rc4566280985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587622#discussion_r4571008891
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flamerobin/package.nix b/pkgs/by-name/fl/flamerobin/package.nix
> @@ -32,7 +32,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    license = lib.licenses.AND [
> +      lib.licenses.mit
> +      (lib.licenses.mkLicense {
> +        shortName = "ibpp";
> +        fullName = "IBPP License v1.1";
> +        url = "https://ibpp.sourceforge.io/license";
> +      })
> +      lib.licenses.lgpl2Only

https://github.com/mariuz/flamerobin/blob/master/res/LGPL
