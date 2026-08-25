From: "Qusic" <Qusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.st: fix build
Date: Tue, 25 Aug 2026 22:34:39 +0000
Message-ID: <556392.rc3858045455@nixpkgs.nixlore.dev>
In-Reply-To: <556392.patch.c62aad2e6d3d@nixpkgs.nixlore.dev>
References: <556392@nixpkgs.nixlore.dev> <556392.patch.c62aad2e6d3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556392#discussion_r3858045455
X-GitHub-Login: Qusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/st/package.nix b/pkgs/by-name/st/st/package.nix

it looks to me this is the only needed fix.

other changes to `makeFlags` and `preBuild` can be removed as i suppose `--static` flag should already be added by nixpkgs's pkg-config wrapper.
