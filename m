From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] superTuxKart: 1.4 -> 1.5
Date: Mon, 27 Oct 2025 21:11:02 +0000
Message-ID: <455861.rc2467098871@nixpkgs.nixlore.dev>
In-Reply-To: <455861.rc2466897187@nixpkgs.nixlore.dev>
References: <455861@nixpkgs.nixlore.dev> <455861.rc2466897187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455861#discussion_r2467098871
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/superTuxKart/package.nix b/pkgs/by-name/su/superTuxKart/package.nix
> @@ -29,8 +28,8 @@
>  let
>    assets = fetchsvn {
>      url = "https://svn.code.sf.net/p/supertuxkart/code/stk-assets";
> -    rev = "18464";
> -    sha256 = "1a84j3psl4cxzkn5ynakpjill7i2f9ki2p729bpmbrvg8fki95aa";
> +    rev = "18621";
> +    sha256 = "sha256-iqQSezGu0tecA53qhrtYA77SLj28WUUCcL4ZCJbK5C8=";

https://github.com/NixOS/nixpkgs/blob/b6659f5d61f337ec2f7471a40baae7398a3c02b1/doc/build-helpers/fetchers.chapter.md#fetchsvn-fetchsvn

> Used with Subversion. Expects `url` to a Subversion directory, `rev`, and `hash`.

`sha265` and `hash` are interchangable, I think.
