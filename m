From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsCross.wasi32.buildPackages.rustc: fix build
Date: Mon, 16 Mar 2026 21:03:35 +0000
Message-ID: <463720.c4070582977@nixpkgs.nixlore.dev>
In-Reply-To: <463720@nixpkgs.nixlore.dev>
References: <463720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463720#issuecomment-4070582977
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @PerchunPak Because we have changed wasilibc, which firefox depends on.

Oh, okay. I've launched nixpkgs-review on nix-community's aarch64-linux builder

EDIT: Just remembered about it. Looks like it did not finish, will re-launch
EDIT2: It tried to compile 4 firefoxes at once...
