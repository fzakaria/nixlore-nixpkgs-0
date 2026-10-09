From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwmf: fix license
Date: Fri, 09 Oct 2026 05:14:23 +0000
Message-ID: <571673.rc4226840555@nixpkgs.nixlore.dev>
In-Reply-To: <571673.patch.115d94373cf0@nixpkgs.nixlore.dev>
References: <571673@nixpkgs.nixlore.dev> <571673.patch.115d94373cf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571673#discussion_r4226840555
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libwmf/package.nix b/pkgs/by-name/li/libwmf/package.nix
> @@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "WMF library from wvWare";
>      homepage = "https://wvware.sourceforge.net/libwmf.html";
>      downloadPage = "https://github.com/caolanm/libwmf/releases";
> -    license = lib.licenses.gpl2Plus;
> +    license = lib.licenses.lgpl2Plus;

[The upstream license is stated to be LGPL-2.1, rather than LGPL-2.0.](https://github.com/caolanm/libwmf/blob/a916f30f6232cf3e28df285fcba5753ee5b1aa0f/COPYING#L161)

```suggestion
    license = lib.licenses.lgpl21Plus;
```
