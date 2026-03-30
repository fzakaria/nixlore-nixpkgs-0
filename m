From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tigervnc: 1.16.1 -> 1.16.2
Date: Mon, 30 Mar 2026 10:18:49 +0000
Message-ID: <504811.r4029532732@nixpkgs.nixlore.dev>
In-Reply-To: <504811@nixpkgs.nixlore.dev>
References: <504811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504811#pullrequestreview-4029532732
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/8110df5ad7abf5d4c0f6fb0f8f978390e77f9685/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/8110df5ad7abf5d4c0f6fb0f8f978390e77f9685).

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
- [x] tested `vncviewer` and its options `-passwd`, `-compresslevel`, `-viewonly`, `-fullscreen`, `-viewonly`, `-nojpeg` and `-qualitylevel`

Not tested (by me):

- [ ] `w0vncserver`
- [ ] `vncserver`
- [ ] `Xvnc`

##### `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
###### `x86_64-linux`

  :white_check_mark: 4 packages built:

- crowbar
- crowbar.dist
- nemu
- tigervnc

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
