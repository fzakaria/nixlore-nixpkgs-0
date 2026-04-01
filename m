From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lasuite-docs: 4.8.1 -> 4.8.4
Date: Wed, 01 Apr 2026 00:46:47 +0000
Message-ID: <504291.rc3019166346@nixpkgs.nixlore.dev>
In-Reply-To: <504291.patch.86463cdd2a54@nixpkgs.nixlore.dev>
References: <504291@nixpkgs.nixlore.dev> <504291.patch.86463cdd2a54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504291#discussion_r3019166346
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lasuite-docs-frontend/package.nix b/pkgs/by-name/la/lasuite-docs-frontend/package.nix
> @@ -12,20 +13,29 @@
> [...]
>  
>    sourceRoot = "${finalAttrs.src.name}/src/frontend";
>  
> +  patches = [
> +    # https://github.com/suitenumerique/docs/pull/2147
> +    (fetchpatch {
> +      url = "https://github.com/Ma27/lasuite-docs/commit/f3b4ae26394b944cf5e666f983c3533cf32e6def.patch";
> +      hash = "sha256-Ucw1KtsFrPvtoeeG2fH5L64Jfcog4RV38Qg+EykGcQY=";

This has since been merged by upstream and as such should be updated to use the following instead:

```suggestion
      url = "https://github.com/suitenumerique/docs/commit/79e909cf6489428d8f6644d772006f73503b7073.patch";
      hash = "sha256-Ucw1KtsFrPvtoeeG2fH5L64Jfcog4RV38Qg+EykGcQY=";
```
