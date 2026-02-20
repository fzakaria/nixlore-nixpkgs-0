From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.licenses: add compound licenses
Date: Fri, 20 Feb 2026 15:44:04 +0000
Message-ID: <468378.rc2833842639@nixpkgs.nixlore.dev>
In-Reply-To: <468378.patch.dbdb37908f53@nixpkgs.nixlore.dev>
References: <468378@nixpkgs.nixlore.dev> <468378.patch.dbdb37908f53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468378#discussion_r2833842639
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/operators.nix b/lib/licenses/operators.nix
> @@ -0,0 +1,110 @@
> [...]
> +    PLUS lib.licenses.eupl11
> +    => { licenseType = "plus"; operator = "+"; license = lib.licenses.eupl11; };
> +    ```
> +
> +    # Type
> +
> +    ```
> +    WITH :: AttrSet -> AttrSet

```suggestion
    PLUS :: AttrSet -> AttrSet
```
