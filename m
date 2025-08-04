From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icewm: 3.8.1 -> 3.8.2
Date: Mon, 04 Aug 2025 14:45:52 +0000
Message-ID: <430731.r3084567287@nixpkgs.nixlore.dev>
In-Reply-To: <430731@nixpkgs.nixlore.dev>
References: <430731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430731#pullrequestreview-3084567287
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/94def634a20494ee057c76998843c015909d6311/pkgs#package-updates

##### Reviewed points

Tested after cherry-picking the commit onto [recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/94def634a20494ee057c76998843c015909d6311)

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
- [x] `nixosTests.{lightdm,sddm,xrdp}` build/pass (these seem to use IceWM in one way or another)
- [x] looks OK in qemu
- [x] localization works

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
