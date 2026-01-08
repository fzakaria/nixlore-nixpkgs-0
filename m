From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: improve docs for 'lib.attrsets.recursiveUpdateUntil'
Date: Thu, 08 Jan 2026 16:41:05 +0000
Message-ID: <454140.rc2673083714@nixpkgs.nixlore.dev>
In-Reply-To: <454140.patch.eda04ce64e5a@nixpkgs.nixlore.dev>
References: <454140@nixpkgs.nixlore.dev> <454140.patch.eda04ce64e5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454140#discussion_r2673083714
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1628,26 +1628,44 @@ rec {
> [...]
> +    This function views its operands `lhs` and `rhs` as a mapping from attribute *paths*
> +    to values.
> +
> +
> +    The caller-provided function `pred` decides whether any given path is one of the following:
> +
> +    - `true`: a value in the mapping
> +    - `false`: an attribute set - that is part of the nesting structure.

```suggestion
    - `false`: an attribute set whose purpose is to create the nesting structure.
```
