From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.types: small performance improvements
Date: Sun, 10 May 2026 21:52:41 +0000
Message-ID: <517843.rc3215582664@nixpkgs.nixlore.dev>
In-Reply-To: <517843.rc3214843094@nixpkgs.nixlore.dev>
References: <517843@nixpkgs.nixlore.dev> <517843.rc3214843094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517843#discussion_r3215582664
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -873,7 +880,7 @@ rec {
>                else
>                  # Filtering makes the merge function more strict
>                  # Meaning it is less lazy
> -                filterAttrs (n: v: v.optionalValue ? value) (
> +                filterAttrValues (v: v.optionalValue ? value) (

Dropped.
