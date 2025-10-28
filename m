From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] superTuxKart: 1.4 -> 1.5
Date: Tue, 28 Oct 2025 11:07:22 +0000
Message-ID: <455861.rc2469092214@nixpkgs.nixlore.dev>
In-Reply-To: <455861.rc2466897187@nixpkgs.nixlore.dev>
References: <455861@nixpkgs.nixlore.dev> <455861.rc2466897187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455861#discussion_r2469092214
X-GitHub-Login: Yarny0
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

Then we should use this opportunity to switch to `hash` which seems perferred in nixpkgs.

(But again, I consider this a non-blocking suggestion for the pull request.)
