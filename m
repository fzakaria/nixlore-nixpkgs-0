From: "gegnep" <gegnep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grimoire-deadlock: init at 1.35.1
Date: Wed, 11 Nov 2026 19:52:03 +0000
Message-ID: <519608.rc4542587409@nixpkgs.nixlore.dev>
In-Reply-To: <519608.patch.66776d3bcaa3@nixpkgs.nixlore.dev>
References: <519608@nixpkgs.nixlore.dev> <519608.patch.66776d3bcaa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519608#discussion_r4542587409
X-GitHub-Login: gegnep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grimoire-deadlock/package.nix b/pkgs/by-name/gr/grimoire-deadlock/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +  writableTmpDirAsHomeHook,
> +  python3,
> +  lib,
> +  vpkmerge-cli,
> +  makeDesktopItem,
> +  p7zip,
> +  xdg-utils,
> +  procps,

needed for rev check

```suggestion
  procps,
  jq,
```
