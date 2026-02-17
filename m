From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socat: 1.8.1.0 -> 1.8.1.1
Date: Tue, 17 Feb 2026 14:01:55 +0000
Message-ID: <491167.r3814128153@nixpkgs.nixlore.dev>
In-Reply-To: <491167@nixpkgs.nixlore.dev>
References: <491167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491167#pullrequestreview-3814128153
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/48c92b091bd558b1cbe81fbc9cb17e724c8b5281/pkgs#package-updates

##### Reviewed points

Everything below tested on `x86_64-linux`:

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
- [x] `socat.tests` build/pass
- [x] `socat tcp-listen:12345 -` works fine
- [x] `${pkgsMusl.socat}/bin/socat tcp-listen:12345 -` works fine

##### Comments

I wonder why all those CI checks fail.  Maybe there was some temporary problem in the staging branch that got resolved?  Maybe it helps to rebase onto current staging and force-push?

Notifying maintainer @ryan4yin

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
