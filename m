From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.licenses: add compound licenses
Date: Fri, 20 Feb 2026 15:57:44 +0000
Message-ID: <468378.rc2833907990@nixpkgs.nixlore.dev>
In-Reply-To: <468378.patch.bb8e1c54e9b9@nixpkgs.nixlore.dev>
References: <468378@nixpkgs.nixlore.dev> <468378.patch.bb8e1c54e9b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468378#discussion_r2833907990
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/helpers.nix b/lib/licenses/helpers.nix
> @@ -0,0 +1,152 @@
> [...]
> +    # Arguments
> +
> +    - [license] License expression to check if free
> +  */
> +  isFree = evaluateProperty (x: x.free) true;
> +
> +  /**
> +    Check wether a license expression is redistributable.

```suggestion
    Check whether a license expression is redistributable.
```
