From: "MaddyGuthridge" <MaddyGuthridge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_7_2.nvidia_x11
Date: Sun, 11 Oct 2026 14:45:14 +0000
Message-ID: <554125.c6110204470@nixpkgs.nixlore.dev>
In-Reply-To: <554125@nixpkgs.nixlore.dev>
References: <554125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554125#issuecomment-6110204470
X-GitHub-Login: MaddyGuthridge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My GPU is a GTX 1650 Ti (mobile). I specifically install the drivers via [`nixos-hardware`](https://github.com/NixOS/nixos-hardware/blob/master/dell/xps/15-9500/nvidia/default.nix), which appears to be picking the 595 driver (specifically 595.71.05, which is seemingly very old).

I don't use flakes, but ran `sudo nix-channel --update` about an hour ago and did a complete rebuild.
