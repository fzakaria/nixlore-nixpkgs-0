From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] systemd: remove bash
Date: Fri, 01 Aug 2025 12:41:07 +0000
Message-ID: <429972.rc2247879957@nixpkgs.nixlore.dev>
In-Reply-To: <429972.rc2247422689@nixpkgs.nixlore.dev>
References: <429972@nixpkgs.nixlore.dev> <429972.rc2247422689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429972#discussion_r2247879957
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -466,7 +465,6 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.mesonOption "version-tag" version)
>      (lib.mesonOption "mode" "release")
>      (lib.mesonOption "tty-gid" "3") # tty in NixOS has gid 3
> -    (lib.mesonOption "debug-shell" "${bashInteractive}/bin/bash")

Set this explicitly to /bin/sh so that this is more clear
