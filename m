From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tigervnc: 1.16.0 -> 1.16.1
Date: Wed, 25 Mar 2026 16:58:18 +0000
Message-ID: <503205.r4008312475@nixpkgs.nixlore.dev>
In-Reply-To: <503205@nixpkgs.nixlore.dev>
References: <503205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503205#pullrequestreview-4008312475
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/6c9a78c09ff4d6c21d0319114873508a6ec01655/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/6c9a78c09ff4d6c21d0319114873508a6ec01655).

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*already done by @r-ryantm, see above*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license still matches upstream
- [x] tested `vncviewer` and its options `-passwd`, `-compresslevel`, `-viewonly`, `-fullscreen`, `-viewonly`, `-nojpeg` and `-qualitylevel`

Not tested (by me):

- [ ] `w0vncserver`
- [ ] `vncserver`
- [ ] `Xvnc`

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
