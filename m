From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynacl: 1.5.0 -> 1.6.0; adopt
Date: Sun, 28 Sep 2025 19:24:31 +0000
Message-ID: <446510.rc2386290580@nixpkgs.nixlore.dev>
In-Reply-To: <446510.patch.74ddb2ff68f8@nixpkgs.nixlore.dev>
References: <446510@nixpkgs.nixlore.dev> <446510.patch.74ddb2ff68f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446510#discussion_r2386290580
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynacl/default.nix b/pkgs/development/python-modules/pynacl/default.nix
> @@ -1,62 +1,65 @@
> [...]
> -      # sphinx 8 compat
> -      url = "https://github.com/pyca/pynacl/commit/81943b3c61b9cc731ae0f2e87b7a91e42fbc8fa1.patch";
> -      hash = "sha256-iO3pBqGW2zZE8lG8khpPjqJso9/rmFbdnwCcBs8iFeI=";
> -    })
> +  build-system = [
> +    cffi
> +    setuptools
> +    wheel

```suggestion
```
