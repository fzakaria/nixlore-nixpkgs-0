From: "AlexAntonik" <AlexAntonik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwmf: fix license
Date: Fri, 09 Oct 2026 08:08:49 +0000
Message-ID: <571673.rc4228024607@nixpkgs.nixlore.dev>
In-Reply-To: <571673.rc4226840555@nixpkgs.nixlore.dev>
References: <571673@nixpkgs.nixlore.dev> <571673.rc4226840555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571673#discussion_r4228024607
X-GitHub-Login: AlexAntonik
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

Thanks
