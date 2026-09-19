From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xvfb-run: move to by-name
Date: Sat, 19 Sep 2026 14:26:00 +0000
Message-ID: <564794.rc4053438483@nixpkgs.nixlore.dev>
In-Reply-To: <564794.patch.6f0527a2ca01@nixpkgs.nixlore.dev>
References: <564794@nixpkgs.nixlore.dev> <564794.patch.6f0527a2ca01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564794#discussion_r4053438483
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xv/xvfb-run/package.nix b/pkgs/by-name/xv/xvfb-run/package.nix
> @@ -8,13 +8,17 @@
> [...]
>    coreutils,
>    installShellFiles,
>    xterm,
>    bashNonInteractive,
>  }:
> +
> +let
> +  fontsConf = texFunctions.fontsConf;

```suggestion
  inherit (texFunctions) fontsConf;
```
