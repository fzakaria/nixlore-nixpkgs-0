From: "elliotberman" <elliotberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: setting NIX_DEBUG breaks RUNPATH of resulting binaries
Date: Mon, 08 Sep 2025 03:12:55 +0000
Message-ID: <434096.c3264432167@nixpkgs.nixlore.dev>
In-Reply-To: <434096@nixpkgs.nixlore.dev>
References: <434096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434096#issuecomment-3264432167
X-GitHub-Login: elliotberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/user-attachments/assets/8e12f967-a87c-44b0-9a5a-e144c64681c1

The diff shows NIX_DEBUG=1 as "old" (red) and unset as "new" (green)

We were experimenting with adding `env.NIX_DEBUG=1` to [saxpy](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/cuda-modules/packages/saxpy/package.nix). I was using `nix develop` so I could see intermediate cmake files.

We were using upstream nixpkgs, not a fork, and I don't believe CUDA overrides CMake version
