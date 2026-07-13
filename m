From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.attrsets.mergeAttrsList: simplify
Date: Mon, 13 Jul 2026 02:41:20 +0000
Message-ID: <541292.rc3567744330@nixpkgs.nixlore.dev>
In-Reply-To: <541292.patch.415584ec2716@nixpkgs.nixlore.dev>
References: <541292@nixpkgs.nixlore.dev> <541292.patch.415584ec2716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541292#discussion_r3567744330
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1582,7 +1582,7 @@ rec {
>      Merge a list of attribute sets together using the `//` operator.
>      In case of duplicate attributes, values from later list elements take precedence over earlier ones.
>      The result is the same as `foldl mergeAttrs { }`, but the performance is better for large inputs.
> -    For n list elements, each with an attribute set containing m unique attributes, the complexity of this operation is O(nm log n).

I removed this sentence because this now depends on the implementation of `listToAttrs` in NixCPP.
