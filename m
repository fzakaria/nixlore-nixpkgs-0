From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: use stdenv.mkDerivation instead of qt5.mkDerivation
Date: Mon, 26 Jan 2026 13:44:52 +0000
Message-ID: <483875.rc2727669145@nixpkgs.nixlore.dev>
In-Reply-To: <483875.patch.6f158658d28b@nixpkgs.nixlore.dev>
References: <483875@nixpkgs.nixlore.dev> <483875.patch.6f158658d28b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483875#discussion_r2727669145
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreboot-configurator/default.nix b/pkgs/tools/misc/coreboot-configurator/default.nix
> @@ -36,6 +36,7 @@ mkDerivation {
>      ninja
>      pkg-config
>      wrapQtAppsHook
> +    wrapQtAppsHook

```suggestion
```
