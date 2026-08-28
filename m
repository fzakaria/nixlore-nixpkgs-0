From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sm64ap: init at 0-unstable-2026-07-27
Date: Fri, 28 Aug 2026 19:28:57 +0000
Message-ID: <556081.rc3883455281@nixpkgs.nixlore.dev>
In-Reply-To: <556081.patch.3514a2b8a9ce@nixpkgs.nixlore.dev>
References: <556081@nixpkgs.nixlore.dev> <556081.patch.3514a2b8a9ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556081#discussion_r3883455281
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/sm64ap/package.nix b/pkgs/by-name/sm/sm64ap/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    homepage = "https://github.com/N00byKing/sm64ex/tree/archipelago";
> +    description = "Fork of sm64ex adding a link to archipelago";
> +    longDescription = ''
> +      Note that you must supply a baserom yourself to extract assets from.
> +      If you are not using an US baserom, you must overwrite the "region" attribute with either "eu" or "jp".

```suggestion
      Note that you must supply a baserom yourself from which to extract assets.
      If you are not using a US baserom, you must overwrite the "region" attribute with either "eu" or "jp".
```
