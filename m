From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.types: introduce a `fileset` type
Date: Mon, 28 Jul 2025 09:26:41 +0000
Message-ID: <428293.rc2235546977@nixpkgs.nixlore.dev>
In-Reply-To: <428293.rc2231417529@nixpkgs.nixlore.dev>
References: <428293@nixpkgs.nixlore.dev> <428293.rc2231417529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428293#discussion_r2235546977
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -1012,4 +1013,49 @@ in
> [...]
> +
> +    # Type
> +
> +    ```
> +    empty :: FileSet
> +    ```
> +  */
> +  empty = _emptyWithoutBase;

@infinisil actually had a look at my changes before I created this PR, but it would still be nice to have his opinion on the topic written here.
