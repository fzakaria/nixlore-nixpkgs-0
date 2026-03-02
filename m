From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: fix SIGHUP in certain flaky tests
Date: Mon, 02 Mar 2026 22:23:07 +0000
Message-ID: <495372.rc2874968032@nixpkgs.nixlore.dev>
In-Reply-To: <495372.patch.818e8ba6da2f@nixpkgs.nixlore.dev>
References: <495372@nixpkgs.nixlore.dev> <495372.patch.818e8ba6da2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495372#discussion_r2874968032
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -46,14 +46,20 @@ let
> [...]
>      hash = "sha256-FlNamt8LEANzZOLWEqrT2fTso6NElJztdNEvr0vVHSU=";
>    };
>  
> -  patches = [ ./fix-kill-doctest.patch ];
> +  patches = [
> +    ./fix-kill-doctest.patch
> +    # See https://redirect.github.com/NixOS/nixpkgs/pull/487081#issuecomment-3953615275,
> +    # https://redirect.github.com/NixOS/nixpkgs/issues/495290

```suggestion
    # See https://github.com/NixOS/nixpkgs/pull/487081#issuecomment-3953615275,
    # https://github.com/NixOS/nixpkgs/issues/495290
```
unless going through `redirect.github.com` is intentional?
