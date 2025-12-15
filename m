From: "Claudiney-Santos" <Claudiney-Santos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: megasync: fails to build
Date: Mon, 15 Dec 2025 02:03:27 +0000
Message-ID: <470381.c3652596396@nixpkgs.nixlore.dev>
In-Reply-To: <470381@nixpkgs.nixlore.dev>
References: <470381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470381#issuecomment-3652596396
X-GitHub-Login: Claudiney-Santos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those having problem with `megasync` on channel `nixos-25.11`, this issue is already fixed on the github branches `nixos-unstable` and `release-25.11`. I'm not a maintainer, but the page [Pinning Nixpkgs](https://nix.dev/reference/pinning-nixpkgs.html) implies that once it is properly tested it's going to be merged to `nixos-25.11`.
My home manager config uses both stable and unstable packages, so my solution in the meanwhile is to use stable channel for most of the packages and set the option `services.megasync.package` to specifically utilize the package of the unstable channel.
I guess another way to solve this is to use the tarball of `release-25.11`:
https://github.com/nixos/nixpkgs/archive/release-25.11.tar.gz
