From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tigervnc: 1.15.0 -> 1.16.0
Date: Sat, 24 Jan 2026 11:06:12 +0000
Message-ID: <483228.r3701416435@nixpkgs.nixlore.dev>
In-Reply-To: <483228@nixpkgs.nixlore.dev>
References: <483228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483228#pullrequestreview-3701416435
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/88d3861acdd3d2f0e361767018218e51810df8a1/pkgs#package-updates

##### Reviewed points

Everything below tested on `x86_64-linux`, after cherry-picking the pull request at hand onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/88d3861acdd3d2f0e361767018218e51810df8a1):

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

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
