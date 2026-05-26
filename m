From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linuxPackages.nvidiaPackages: move the driver derivation into binaries.nix, find nvidia-settings data via XDG
Date: Tue, 26 May 2026 18:37:14 +0000
Message-ID: <519313.rc3306043310@nixpkgs.nixlore.dev>
In-Reply-To: <519313.rc3305546649@nixpkgs.nixlore.dev>
References: <519313@nixpkgs.nixlore.dev> <519313.rc3305546649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519313#discussion_r3306043310
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix b/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix

I seem to recall that it wasn't the only difference, so this probably needs to be tested with invalidateFetcherByDrvHash: https://github.com/NixOS/nixpkgs/blob/97cd9db338dd97a8d7137f5391ec07077fb7b2d6/pkgs/build-support/testers/default.nix#L132C3-L132C29
