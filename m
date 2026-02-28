From: "ilaikim99" <ilaikim99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Sat, 28 Feb 2026 13:32:10 +0000
Message-ID: <489947.c3977172395@nixpkgs.nixlore.dev>
In-Reply-To: <489947@nixpkgs.nixlore.dev>
References: <489947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489947#issuecomment-3977172395
X-GitHub-Login: ilaikim99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kernel 6.19 restructured DRM GEM object APIs in a way that breaks NVIDIA 570.x/580.x drivers. Three options: apply the CachyOS patch via a NixOS overlay (with correct sha256), pin to kernel 6.18, or use NVIDIA 580.126.18 which has native 6.19 support. Working nix configs for all three: https://cacheoverflow.dev/blog/eFi2Lw4W
