From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Tue, 10 Feb 2026 10:07:38 +0000
Message-ID: <488508.rc2787014055@nixpkgs.nixlore.dev>
In-Reply-To: <488508.rc2784945111@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.rc2784945111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2787014055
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

Makes sense, thanks for the example!
