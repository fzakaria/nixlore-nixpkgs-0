From: "AlexAntonik" <AlexAntonik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ioctl-opt: fix license
Date: Tue, 13 Oct 2026 21:00:15 +0000
Message-ID: <573269.rc4263964140@nixpkgs.nixlore.dev>
In-Reply-To: <573269.rc4263872282@nixpkgs.nixlore.dev>
References: <573269@nixpkgs.nixlore.dev> <573269.rc4263872282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573269#discussion_r4263964140
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ioctl-opt/default.nix b/pkgs/development/python-modules/ioctl-opt/default.nix
> @@ -24,7 +24,7 @@ buildPythonPackage rec {
>    meta = {
>      description = "Pythonified linux asm-generic/ioctl.h";
>      homepage = "https://github.com/vpelletier/python-ioctl-opt";
> -    license = lib.licenses.gpl2Plus;
> +    license = lib.licenses.lgpl2Plus;

Also this commit clarifies upstream intent https://github.com/vpelletier/python-ioctl-opt/commit/4a8d244497d4ef445ea747557b5178c711b51086
