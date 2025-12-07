From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: 2.4.15 -> 2.4.16
Date: Sun, 07 Dec 2025 09:11:34 +0000
Message-ID: <468507.r3549179058@nixpkgs.nixlore.dev>
In-Reply-To: <468507@nixpkgs.nixlore.dev>
References: <468507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468507#pullrequestreview-3549179058
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/f61125a668a320878494449750330ca58b78c557/pkgs#package-updates

##### Reviewed points

Everything below tested after cherry-picking https://github.com/NixOS/nixpkgs/pull/465756 and the pull request at hand onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/f61125a668a320878494449750330ca58b78c557).

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license still matches upstream
- [x] `cups.tests` build/pass
- [x] printing works: `cups` called printer filters and backends as expected. (I didn't print on real printer hardware, but verified that backends are invoked and data is delivered to them.)

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
