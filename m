From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hypothesis: 6.151.10 -> 6.156.1
Date: Mon, 06 Jul 2026 21:45:48 +0000
Message-ID: <539081.rc3532226509@nixpkgs.nixlore.dev>
In-Reply-To: <539081.patch.26317899f1d6@nixpkgs.nixlore.dev>
References: <539081@nixpkgs.nixlore.dev> <539081.patch.26317899f1d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539081#discussion_r3532226509
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
> @@ -82,46 +103,13 @@ buildPythonPackage rec {
>    setupHook = ./setup-hook.sh;
>  
>    disabledTests = [
> -    # racy, fails to find a file sometimes
> -    "test_recreate_charmap"
> -    "test_uses_cached_charmap"
> -    # fail when using CI profile
> +    # # fail when using CI profile

```suggestion
    # fail when using CI profile
```
