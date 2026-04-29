From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Wed, 29 Apr 2026 01:57:34 +0000
Message-ID: <498612.c4340322526@nixpkgs.nixlore.dev>
In-Reply-To: <498612@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#issuecomment-4340322526
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken nvidia-persistenced:

```
error: attribute 'makeFlags' missing
at /nix/store/i1937ilxl8izp395fm7yhzwz8wgxjjd3-source/pkgs/os-specific/linux/nvidia-x11/persistenced.nix:40:15:
    39|
    40|   makeFlags = nvidia_x11.makeFlags ++ [ "DATE=true" ];
      |               ^
    41|
Did you mean cmakeFlags?
```
