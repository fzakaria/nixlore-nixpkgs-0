From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cudnn: add missing nvrtc runtime dependency
Date: Tue, 16 Dec 2025 16:10:04 +0000
Message-ID: <471394.c3661314777@nixpkgs.nixlore.dev>
In-Reply-To: <471394@nixpkgs.nixlore.dev>
References: <471394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471394#issuecomment-3661314777
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for troubleshooting this, sorry I wasn’t able to help.

Any ideas for which versions of cuDNN this occurs or for which hardware? I ask because I need to make sure changes to package expressions don’t break out of tree consumers (the most important being https://github.com/nixos-cuda/cuda-legacy).
