From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.interruptingcow: migrate to pyproject, enable __structuredAttrs, use finalAttrs
Date: Sat, 13 Jun 2026 17:02:20 +0000
Message-ID: <530352.rc3408292053@nixpkgs.nixlore.dev>
In-Reply-To: <530352.patch.5272c2a61262@nixpkgs.nixlore.dev>
References: <530352@nixpkgs.nixlore.dev> <530352.patch.5272c2a61262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530352#discussion_r3408292053
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/interruptingcow/default.nix b/pkgs/development/python-modules/interruptingcow/default.nix
> @@ -2,21 +2,28 @@
> [...]
> +  pyproject = true;
> +
> +  __structuredAttrs = true;
>  
>    src = fetchPypi {
> -    inherit pname version;
> +    inherit (finalAttrs) pname version;
>      sha256 = "3e8cd5058b651e625702cba53e3b1fb76d7a5ec07ab69c52a167a9f784e3306c";

```suggestion
    hash = "sha256-PozVBYtlHmJXAsulPjsft216XsB6tpxSoWep94TjMGw=";
```
