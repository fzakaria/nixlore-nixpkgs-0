From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: 2.4.3 -> 2.4.4
Date: Wed, 13 May 2026 10:19:53 +0000
Message-ID: <519492.r4280568348@nixpkgs.nixlore.dev>
In-Reply-To: <519492@nixpkgs.nixlore.dev>
References: <519492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519492#pullrequestreview-4280568348
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/da5ad661ba4e5ef59ba743f0d112cbc30e474f32/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, after rebasing [the pull request's branch](https://github.com/NixOS/nixpkgs/pull/519492/commits/a12530317ab93135f25e225a34ca2409b8255eb3) onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/da5ad661ba4e5ef59ba743f0d112cbc30e474f32).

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

- [ ] license matches upstream  (*see below*)
- [x] with proper config file, dovecot finds emails in its `maildir` and delivers them via POP3 and IMAP (tested with thunderbird)
- [x] `dovecot.tests` build/pass

##### Possible improvements

Licensing of dovecot is compilcated, as they license parts of their source tree with different licenses.  Our derivation currently lists `mit`, `publicDomain`, `lgpl21Only`, `bsd3`, `bsdOriginal`.  Their [`COPYING` file](https://github.com/dovecot/core/blob/2.4.4/COPYING) also refers to the "UNICODE LICENSE V3" (that would be our `unicode-30`).  We should probably add that to the list of licenses.  It is also a free license, so adding this should not cause any problems (but I am not a layer...).

#### `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
##### `x86_64-linux`

  :white_check_mark: 2 packages built:

- dovecot
- dovecot_pigeonhole

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
