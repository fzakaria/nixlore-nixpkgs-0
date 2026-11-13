From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] treewide: fix licenses
Date: Fri, 13 Nov 2026 17:04:40 +0000
Message-ID: <587622.rc4566270919@nixpkgs.nixlore.dev>
In-Reply-To: <587622.patch.ae14870f1505@nixpkgs.nixlore.dev>
References: <587622@nixpkgs.nixlore.dev> <587622.patch.ae14870f1505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587622#discussion_r4566270919
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/icingaweb2/default.nix b/pkgs/servers/icingaweb2/default.nix
> @@ -37,7 +37,7 @@ stdenvNoCC.mkDerivation rec {
>        Analyse problems and act on them.
>      '';
>      homepage = "https://www.icinga.com/products/icinga-web-2/";
> -    license = lib.licenses.gpl2Plus;
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Plus;
```
[This commit](https://github.com/Icinga/icingaweb2/commit/662de28f85f545d035d52a054997bd27de2c12d4) adds the "GPL-3.0-or-later" identifier to the headers of the source files.
