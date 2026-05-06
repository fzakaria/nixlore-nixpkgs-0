From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xterm: 409 -> 410
Date: Wed, 06 May 2026 22:22:57 +0000
Message-ID: <516065.rc3197877764@nixpkgs.nixlore.dev>
In-Reply-To: <516065.patch.88bcaec6b84f@nixpkgs.nixlore.dev>
References: <516065@nixpkgs.nixlore.dev> <516065.patch.88bcaec6b84f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516065#discussion_r3197877764
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
> @@ -24,14 +24,14 @@
> [...]
>    pname = "xterm";
> -  version = "409";
> +  version = "410";
>  
>    src = fetchurl {
>      urls = [
>        "https://invisible-island.net/archives/xterm/${finalAttrs.pname}-${finalAttrs.version}.tgz"
>        "https://invisible-mirror.net/archives/xterm/${finalAttrs.pname}-${finalAttrs.version}.tgz"

```suggestion
      "https://invisible-island.net/archives/xterm/xterm-${finalAttrs.version}.tgz"
      "https://invisible-mirror.net/archives/xterm/xterm-${finalAttrs.version}.tgz"
```
