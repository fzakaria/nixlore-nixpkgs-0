From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.types: introduce a `fileset` type
Date: Mon, 28 Jul 2025 17:45:26 +0000
Message-ID: <428293.rc2237428671@nixpkgs.nixlore.dev>
In-Reply-To: <428293.rc2231421871@nixpkgs.nixlore.dev>
References: <428293@nixpkgs.nixlore.dev> <428293.rc2231421871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428293#discussion_r2237428671
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -1012,4 +1013,49 @@ in
> [...]
> +
> +    isFileset 1
> +    => false
> +    ```
> +
> +    :::
> +  */
> +  isFileset = x: (_coerceResult "" x).success;

Don't think it's worth it tbh, the fileset library is not that performant anyways (it's not a primary goal either)
