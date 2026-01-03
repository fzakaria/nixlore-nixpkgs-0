From: "evilbulgarian" <evilbulgarian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ledger-live-desktop: NIXOS_OZONE_WL prevents app from properly starting
Date: Sat, 03 Jan 2026 00:51:54 +0000
Message-ID: <433150.c3706550085@nixpkgs.nixlore.dev>
In-Reply-To: <433150@nixpkgs.nixlore.dev>
References: <433150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433150#issuecomment-3706550085
X-GitHub-Login: evilbulgarian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same issue for me on sway + wayland: system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.31.2+2, nixpkgs: /nix/store/kzglnhhyny44w3fccl9z8wnkhvniwi52-source

64:00.0 VGA compatible controller: Advanced Micro Devices, Inc. [AMD/ATI] Phoenix1 (rev dd)
 and model name	: AMD Ryzen 7 PRO 7840U w/ Radeon 780M Graphics

the fix for me was `ledger-live-desktop --disable-gpu`
