From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exim: 4.99.5 -> 4.100
Date: Sat, 22 Aug 2026 07:32:52 +0000
Message-ID: <554879.r4999499687@nixpkgs.nixlore.dev>
In-Reply-To: <554879@nixpkgs.nixlore.dev>
References: <554879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554879#pullrequestreview-4999499687
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/ffb3c9b700e759be2ef13237c9d8f953b32a1e46/pkgs#package-updates

Everything below built/tested on `x86_64-linux` inside a current NixOS 26.05, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/554879/commits/b909e21357acf113b41128aa7ddcdfa65fcfda41) onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/ffb3c9b700e759be2ef13237c9d8f953b32a1e46).

##### Reviewed points

- [x] package name fits guidelines  (*not touched*)
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE  (*too many*)
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*already done by @r-ryantm, see above*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license still matches upstream (*see below*)
- [x] with proper config file, exim accepts emails via SMTP port 25 and forwards them via `local_delivery` to dovecot

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
