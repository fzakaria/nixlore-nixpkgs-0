From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphest: init at 1.8.2-unstable-2026-01-21
Date: Mon, 02 Feb 2026 09:07:41 +0000
Message-ID: <444217.c3833873113@nixpkgs.nixlore.dev>
In-Reply-To: <444217@nixpkgs.nixlore.dev>
References: <444217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444217#issuecomment-3833873113
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No. The binary cache of `electron` in the current master branch ([e08ca96](https://github.com/NixOS/nixpkgs/commit/e08ca96e81d67ac5fc51b148ef27585818178be7)) is available on cache.nixos.org. At any rate, even if that is not the case, when I do not want to build large packages, I will rebase onto the unstable branch.

That is so weird, I tried to `git checkout` that e08ca96e81d67ac5fc51b148ef27585818178be7 and I still noticed `nix build -Lf. electron` begins to build it. I also tried to `git checkout 16eb40954f5f5f3137e821187d3d1f7258000219` from https://hydra.nixos.org/build/320752106#tabs-buildinputs and it still didn't work. I even tried to `nix-store --realize /nix/store/2z49xd7b993h6qx71y335zr0s3l5klrp-electron-38.8.0` from https://hydra.nixos.org/build/320752106#tabs-details and `nix build -Lf. electron` still began building :(.
