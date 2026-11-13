From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iproute2: 7.2.0 -> 7.3.0
Date: Fri, 13 Nov 2026 14:50:37 +0000
Message-ID: <585573.r5893101071@nixpkgs.nixlore.dev>
In-Reply-To: <585573@nixpkgs.nixlore.dev>
References: <585573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585573#pullrequestreview-5893101071
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/d4f25a3e562008648d45bcf2d70bcc7422cad84e/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, after rebasing [the branch](https://github.com/NixOS/nixpkgs/pull/585573/commits/5b0a2bc648c3326093ce31594230c307721b66e9) onto [current/recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/d4f25a3e562008648d45bcf2d70bcc7422cad84e).

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*too many*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license matches upstream
- [x] `pkgs{,Cross.aarch64-multiplatform,Static,i686Linux}.iproute2` build
- [ ] `pkgsCross.musl64.iproute2` cannot be built, as a dependency (`tzdata`) fails
- [x] `pkgs.iproute2.tests` build/pass  (*also tested by @Cosipa, see above*)
- [x] `ip link`, `ip addr`, `ip route` produce plausible output for `pkgs{,Static}.iproute2`

##### Possible improvements

Hi @Cosipa, and thanks for the package update!
I suggest to split the change that adds you as new maintainer into a separate commit, but please consider that suggestion to be very non-blocking, i.e., I wouldn't mind that pull request being merged as it is.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
