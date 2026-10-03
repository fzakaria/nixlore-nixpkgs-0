From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 11.1.1 -> 11.1.2
Date: Sat, 03 Oct 2026 08:43:17 +0000
Message-ID: <568777.r5399770718@nixpkgs.nixlore.dev>
In-Reply-To: <568777@nixpkgs.nixlore.dev>
References: <568777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568777#pullrequestreview-5399770718
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/c59305bab2065cfecc4944690d9eedbb56f3a9fa/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/568777/commits/fa4104a581d270ad5a0095b5d6454c9fe1243de8) onto [current/recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/c59305bab2065cfecc4944690d9eedbb56f3a9fa).

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on *`x86_64-linux`*
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  ([*already done by @trofi, see above and below*](https://github.com/NixOS/nixpkgs/pull/568777#issuecomment-5923739457))
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [ ] license matches upstream  (*see below*)
- [x] `pkgs.qemu.tests` build/pass
- [x] `nixosTests.qemu-{firmware,vm-{external-disk-image,restrictnetwork,store,volatile-root}}` build/pass

##### Possible improvements

Following https://wiki.qemu.org/License, the license should be `gpl2Only`.

##### Comments

Regarding the build failures in the [rebuild report by @trofi](https://github.com/NixOS/nixpkgs/pull/568777#issuecomment-5923739457):

*   [`qemu_full` also fails on Hydra](https://hydra.nixos.org/build/347845369)
*   [`prowler` also fails on Hydra](https://hydra.nixos.org/build/347808187) ([but likely succeeds with the next channel update](https://hydra.nixos.org/build/347842346))
*   `cloud-init` builds on my machine

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
