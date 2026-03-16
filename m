From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supertux: 0.6.3 -> 0.7.0
Date: Mon, 16 Mar 2026 17:34:41 +0000
Message-ID: <500247.r3955547409@nixpkgs.nixlore.dev>
In-Reply-To: <500247@nixpkgs.nixlore.dev>
References: <500247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500247#pullrequestreview-3955547409
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/5b2c2d84341b2afb5647081c1386a80d7a8d8605/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/5b2c2d84341b2afb5647081c1386a80d7a8d8605).

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*already done by @ddogfoodd*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More

- [x] Played first level .. works nice.

##### Possible improvements

The license [seems to be GPL3+](https://github.com/SuperTux/supertux/blob/v0.7.0/LICENSE.txt).

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
