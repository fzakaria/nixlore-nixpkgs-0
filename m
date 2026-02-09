From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Mon, 09 Feb 2026 23:44:04 +0000
Message-ID: <488508.rc2785076583@nixpkgs.nixlore.dev>
In-Reply-To: <488508.rc2784945111@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.rc2784945111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2785076583
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -239,7 +239,6 @@ stdenv.mkDerivation (finalAttrs: {
>    patches = [
>      ./0001-Start-device-units-for-uninitialised-encrypted-devic.patch
>      ./0003-Fix-NixOS-containers.patch
> -    ./0004-Add-some-NixOS-specific-unit-directories.patch

It seems like this was never documented anywhere. And at this point I even doubt the corresponding functionality was ever implemented in `nix-env`. I can't find anything.

Do you still feel we need to add this to the release notes?
