From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: fix license
Date: Fri, 09 Oct 2026 19:41:01 +0000
Message-ID: <572190.rc4233917183@nixpkgs.nixlore.dev>
In-Reply-To: <572190.patch.6e516258a57e@nixpkgs.nixlore.dev>
References: <572190@nixpkgs.nixlore.dev> <572190.patch.6e516258a57e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572190#discussion_r4233917183
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/peazip/package.nix b/pkgs/by-name/pe/peazip/package.nix
> @@ -132,7 +132,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>        Supports 7Z, 7-Zip sfx, ACE, ARJ, Brotli, BZ2, CAB, CHM, CPIO, DEB, GZ, ISO, JAR, LHA/LZH, NSIS, OOo, PEA, RAR, RPM, split, TAR, Z, ZIP, ZIPX, Zstandard.
>      '';
> -    license = lib.licenses.gpl3Only;
> +    license = lib.licenses.lgpl3Only;

```suggestion
    license = lib.licenses.lgpl3Plus;
```
E.g. https://github.com/peazip/PeaZip/blob/6487c72fe48e501b775cfd82611b4f2e3a3e62d0/PeaZip.ShellEx/PeaZip.ShellEx/AnalyzeCommand.cpp#L6
