From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamLayeredImage: normalize symlinks to mode 0777
Date: Sun, 22 Nov 2026 14:40:47 +0000
Message-ID: <591732.c7080723359@nixpkgs.nixlore.dev>
In-Reply-To: <591732@nixpkgs.nixlore.dev>
References: <591732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591732#issuecomment-7080723359
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah, that makes sense. Could this be reproduced using `nix-build --argstr system aarch64-darwin nixosTests.docker-tools`? I don't think we wire the vm host's `pkgs` into `examples.nix` yet, but that could be done.
