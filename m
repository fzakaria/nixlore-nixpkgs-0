From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llama-cpp-cuda: not build on Hydra?
Date: Sat, 21 Nov 2026 16:10:04 +0000
Message-ID: <591314.c7065434291@nixpkgs.nixlore.dev>
In-Reply-To: <591314@nixpkgs.nixlore.dev>
References: <591314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591314#issuecomment-7065434291
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a bug, we cannot build and distribute unfree software from Hydra. The comment you request is the fact that it is unfree. It may be on Flox's cache due to an agreement they have with Nvidia.
https://flox.dev/docs/concepts/cuda-catalog-and-cache#nix-users-getting-cuda-packages-from-flox%E2%80%99s-public-binary-cache
