From: "RAVENz46" <RAVENz46@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Fri, 03 Oct 2025 14:39:10 +0000
Message-ID: <442904.rc2402201860@nixpkgs.nixlore.dev>
In-Reply-To: <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r2402201860
X-GitHub-Login: RAVENz46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portmaster/package.nix b/pkgs/by-name/po/portmaster/package.nix
> @@ -0,0 +1,291 @@
> [...]
> +  librsvg,
> +  makeDesktopItem,
> +  copyDesktopItems,
> +  autoPatchelfHook,
> +}:
> +
> +let
> +  portmasterUI = buildNpmPackage rec {

```suggestion
  portmasterUI = buildNpmPackage (finalAttrs: {
```
I apologize for requesting revisions after approval.
It is better to switch to finalAttrs.
Same for other places.
