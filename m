From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] octodns: 1.15.0 -> 1.21.1
Date: Wed, 05 Aug 2026 10:39:25 +0000
Message-ID: <505165.rc3719886456@nixpkgs.nixlore.dev>
In-Reply-To: <505165.patch.53a06c036a26@nixpkgs.nixlore.dev>
References: <505165@nixpkgs.nixlore.dev> <505165.patch.53a06c036a26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505165#discussion_r3719886456
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octodns/providers/bind/package.nix b/pkgs/by-name/oc/octodns/providers/bind/package.nix
> @@ -20,6 +21,14 @@ buildPythonPackage rec {
>      hash = "sha256-pqcG39iHXjlL5U2InSkg0J7nhQ0TUK8+aYh6UKddSGU=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      # Fix SRV record validation test
> +      url = "https://github.com/octodns/octodns-bind/pull/108.patch";

can you please use the patch of the commit which got already merged? its considered to be a more stable uri
