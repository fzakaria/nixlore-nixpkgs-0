From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usb-blaster-udev-rules: set pname and version instead of name
Date: Tue, 11 Aug 2026 21:53:20 +0000
Message-ID: <551397.rc3761990129@nixpkgs.nixlore.dev>
In-Reply-To: <551397.patch.bc28bfac5056@nixpkgs.nixlore.dev>
References: <551397@nixpkgs.nixlore.dev> <551397.patch.bc28bfac5056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551397#discussion_r3761990129
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usb-blaster-udev-rules/package.nix b/pkgs/by-name/us/usb-blaster-udev-rules/package.nix
> @@ -5,7 +5,8 @@
>  }:
>  
>  stdenvNoCC.mkDerivation rec {
> -  name = "usb-blaster-udev-rules";
> +  pname = "usb-blaster-udev-rules";
> +  version = "0";

why not `0-unstable-YYYY-MM-DD` then?
