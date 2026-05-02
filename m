From: "ArmelClo" <ArmelClo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal-phosh: pkgsCross.aarch64-multiplatform.xdg-desktop-portal-phosh fails on x86_64-linux
Date: Sat, 02 May 2026 17:41:53 +0000
Message-ID: <510098.c4364373337@nixpkgs.nixlore.dev>
In-Reply-To: <510098@nixpkgs.nixlore.dev>
References: <510098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510098#issuecomment-4364373337
X-GitHub-Login: ArmelClo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xdg-desktop-portal-phosh, is currently not in the latest update in nixpkgs, maybe it would help? (probably not)
Because the XDPP compiles using multiple repositories with different versions of the same Rust libs, Nix with Cargo/Rust are unable to handle that, and so the build is very difficult to do without a major patch of the cargo deps.

If I am unable to resolve this issue, I will just remove it from nixpkgs because I don't have the time to maintain  it.
