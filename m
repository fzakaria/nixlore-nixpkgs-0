From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] secp256k1: 0.6.0 -> 0.7.1
Date: Wed, 23 Jul 2025 10:14:57 +0000
Message-ID: <427320.r3046651145@nixpkgs.nixlore.dev>
In-Reply-To: <427320@nixpkgs.nixlore.dev>
References: <427320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427320#pullrequestreview-3046651145
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/c87b95e25065c028d31a94f06a62927d18763fdf/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested on ARCHITECTURE (*none*)
- [x] any change of upstream are verified (*none*)
- [x] the motives for any special packaging choices are documented (*none*)
- [ ] all depending packages build (*already done by @r-ryantm above*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed (*none*)
- [x] patches that are remotely available are fetched rather than vendored (*none*)

More:

- [x] license still matches upstream

More, tested after cherry-picking onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/c87b95e25065c028d31a94f06a62927d18763fdf):

- [x] `electrum` (which uses `secp256k1` via `python3Packages.coincurve`) starts and lists known transactions and addresses

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
