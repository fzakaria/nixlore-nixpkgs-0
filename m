From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] theia-ide: init at 1.64.100
Date: Fri, 13 Feb 2026 21:07:06 +0000
Message-ID: <442375.rc2806095101@nixpkgs.nixlore.dev>
In-Reply-To: <442375.patch.c1501bf68904@nixpkgs.nixlore.dev>
References: <442375@nixpkgs.nixlore.dev> <442375.patch.c1501bf68904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442375#discussion_r2806095101
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/theia-ide/package.nix b/pkgs/by-name/th/theia-ide/package.nix
> @@ -0,0 +1,208 @@
> [...]
> +  makeDesktopItem,
> +  writableTmpDirAsHomeHook,
> +  yarnBuildHook,
> +  yarnConfigHook,
> +  yarnInstallHook,
> +
> +  libsecret,
> +  xorg,

```suggestion
    libX11
    libxkbfile
```
The `xorg` namespace is deprecated (see #479553).
