From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ioctl-opt: fix license
Date: Tue, 13 Oct 2026 20:50:16 +0000
Message-ID: <573269.rc4263872282@nixpkgs.nixlore.dev>
In-Reply-To: <573269.patch.1516611971ec@nixpkgs.nixlore.dev>
References: <573269@nixpkgs.nixlore.dev> <573269.patch.1516611971ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573269#discussion_r4263872282
X-GitHub-Login: Sigmanificient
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

Both of them seem present in the repo, can you investigate?
