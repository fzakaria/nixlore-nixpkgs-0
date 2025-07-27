From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pv: 1.9.31 -> 1.9.34
Date: Sun, 27 Jul 2025 07:09:02 +0000
Message-ID: <428738.r3059352896@nixpkgs.nixlore.dev>
In-Reply-To: <428738@nixpkgs.nixlore.dev>
References: <428738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428738#pullrequestreview-3059352896
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/8f91555fd5fd83419bfd26eb4145c958102642d7/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*already done by @r-ryantm*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More (built/tested with pull request's branch, without rebasing/cherry-picking somewhere else):

- [x] license still matches upstream
- [x] `head -c 9999999999 /dev/urandom | pv > /dev/zero` works, looks nice as expected
- [x] `head -c 9999999999 /dev/urandom | pv -cN 1 | tr -d a-z | tr -d A-Z | pv -cN 2 > /dev/zero` works, looks nice as expected

##### Comments

Failing packages (`cider-2`, `flexoptix-app`, `krunker`) also fail without this pull request (tested on the [base commit](https://github.com/NixOS/nixpkgs/tree/8f91555fd5fd83419bfd26eb4145c958102642d7) of the pull request), all due to download problems.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
