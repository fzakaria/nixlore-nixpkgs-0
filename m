From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.types: introduce a `fileset` type
Date: Fri, 25 Jul 2025 15:24:53 +0000
Message-ID: <428293.rc2231417529@nixpkgs.nixlore.dev>
In-Reply-To: <428293.patch.b99df9d49420@nixpkgs.nixlore.dev>
References: <428293@nixpkgs.nixlore.dev> <428293.patch.b99df9d49420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428293#discussion_r2231417529
X-GitHub-Login: roberth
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

I don't see much of a problem with this, considering it's equal to `unions [ ]`, but @infinisil may know of a missing requirement.
