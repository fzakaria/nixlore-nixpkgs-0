From: "nukdokplex" <nukdokplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson_201310w: keep the resource file name relative in the PPD
Date: Fri, 23 Oct 2026 03:34:25 +0000
Message-ID: <568735.rc4355828882@nixpkgs.nixlore.dev>
In-Reply-To: <568735.patch.7f1ce114e5c3@nixpkgs.nixlore.dev>
References: <568735@nixpkgs.nixlore.dev> <568735.patch.7f1ce114e5c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568735#discussion_r4355828882
X-GitHub-Login: nukdokplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson_201310w/package.nix b/pkgs/by-name/ep/epson_201310w/package.nix
> @@ -45,8 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    postFixup = ''
>      substituteInPlace $out/share/cups/model/EPSON_L120.ppd \
> -      --replace-fail "/home/epson/projects/PrinterDriver/P2/_rpmbuild/SOURCES/epson-inkjet-printer-201310w-1.0.1/watermark" "$out/watermark" \
> -      --replace-fail "Epson_201310w.1.data" "$out/resource/Epson_201310w.1.data"
> +      --replace-fail "/home/epson/projects/PrinterDriver/P2/_rpmbuild/SOURCES/epson-inkjet-printer-201310w-1.0.1/watermark" "$out/watermark"

lgtm
