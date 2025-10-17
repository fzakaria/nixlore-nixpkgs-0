From: "krizSolution" <krizSolution@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-drm
Date: Fri, 17 Oct 2025 19:36:14 +0000
Message-ID: <452057.c3416854019@nixpkgs.nixlore.dev>
In-Reply-To: <452057@nixpkgs.nixlore.dev>
References: <452057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452057#issuecomment-3416854019
X-GitHub-Login: krizSolution
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay, while it did indeed not build using `nix-rebuild build`
i tried building with `nixos-rebuild -v --upgrade --show-trace boot` and it did finish. but apparently the `--upgrade` got me from kernel 6.17.2 to 6.17.3, so maybe it was a bug after all...
