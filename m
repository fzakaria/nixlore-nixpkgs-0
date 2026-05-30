From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: 4.99.3 -> 4.99.4
Date: Sat, 30 May 2026 06:00:39 +0000
Message-ID: <525616.r4394773721@nixpkgs.nixlore.dev>
In-Reply-To: <525616@nixpkgs.nixlore.dev>
References: <525616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525616#pullrequestreview-4394773721
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/64c08a7ca051951c8eae34e3e3cb1e202fe36786/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/525616/commits/10648d2877b9ab32805bee4690c6dd129c2a8aa1) onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/64c08a7ca051951c8eae34e3e3cb1e202fe36786).

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [x] all depending packages build  (*see below*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license still matches upstream
- [x] with proper config file, exim accepts emails via SMTP port 25 and forwards them via `local_delivery` to dovecot

##### Possible improvements

The `changelog` URL is outdated, as [exim moved away from Github](https://github.com/Exim/exim/commit/84030909c23fbdd6aabcd38b6853d6097f33982d#diff-b335630551682c19a781afebcf4d07bf978fb1f8ac04c6bf87428ed5106870f5). The new link would be `"https://code.exim.org/exim/exim/src/tag/exim-${finalAttrs.version}doc/doc-txt/ChangeLog"`.

#### `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- exim

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
