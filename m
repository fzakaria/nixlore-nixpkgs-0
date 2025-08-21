From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests: fix some tests
Date: Thu, 21 Aug 2025 09:06:24 +0000
Message-ID: <430864.c3209660142@nixpkgs.nixlore.dev>
In-Reply-To: <430864@nixpkgs.nixlore.dev>
References: <430864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430864#issuecomment-3209660142
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not `tests.buildFHSEnv.libtinfo` thats the regular `libtinfo` (https://hydra.nixos.org/build/303572167) failing, which is just an override to `ncurses` (https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/li/libtinfo/package.nix), so I think fixes for that should be a separate PR.
