From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pear-desktop: add configurable launch flags
Date: Mon, 16 Mar 2026 15:15:57 +0000
Message-ID: <500157.rc2941031482@nixpkgs.nixlore.dev>
In-Reply-To: <500157.patch.23fd78a26cf7@nixpkgs.nixlore.dev>
References: <500157@nixpkgs.nixlore.dev> <500157.patch.23fd78a26cf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500157#discussion_r2941031482
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pear-desktop/package.nix b/pkgs/by-name/pe/pear-desktop/package.nix
> @@ -12,6 +12,9 @@
>    pnpmConfigHook,
>    makeDesktopItem,
>    nix-update-script,
> +
> +  # Extra Chromium/Electron flags for driver-specific GPU tuning.

```suggestion
  # Extra Chromium/Electron flags for eg driver-specific GPU tuning
```
