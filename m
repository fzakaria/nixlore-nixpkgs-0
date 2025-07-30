From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.types: introduce a `fileset` type
Date: Wed, 30 Jul 2025 10:45:41 +0000
Message-ID: <428293.rc2242243587@nixpkgs.nixlore.dev>
In-Reply-To: <428293.rc2231421871@nixpkgs.nixlore.dev>
References: <428293@nixpkgs.nixlore.dev> <428293.rc2231421871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428293#discussion_r2242243587
X-GitHub-Login: Niols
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

The change I describe above is pretty easy to implement, though. So if it makes it a bit better, I'm happy to oblige.
