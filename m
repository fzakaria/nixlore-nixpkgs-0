From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.licenses: add compound licenses
Date: Fri, 20 Feb 2026 15:50:27 +0000
Message-ID: <468378.rc2833872275@nixpkgs.nixlore.dev>
In-Reply-To: <468378.patch.bb8e1c54e9b9@nixpkgs.nixlore.dev>
References: <468378@nixpkgs.nixlore.dev> <468378.patch.bb8e1c54e9b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468378#discussion_r2833872275
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/helpers.nix b/lib/licenses/helpers.nix
> @@ -0,0 +1,152 @@
> [...]
> +    # Arguments
> +
> +    - [license] License expression to check if redistributable
> +  */
> +  isRedistributable = evaluateProperty (x: x.redistributable) true;
> +
> +  /**
> +    Check wether any of the given license is required in the license expression.

```suggestion
    Check whether any of the given licenses is required in the license expression.
```
