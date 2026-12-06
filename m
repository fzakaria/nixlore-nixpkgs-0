From: "flashonfire" <flashonfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] perlPackages.JSONPP: fix cross compilation
Date: Sun, 06 Dec 2026 20:15:00 +0000
Message-ID: <598439.c7464126796@nixpkgs.nixlore.dev>
In-Reply-To: <598439@nixpkgs.nixlore.dev>
References: <598439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598439#issuecomment-7464126796
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## cross `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598439 --pkgs=pkgsCross.aarch64-multiplatform`
Commit: `9677a7f81f7c18b30e64ed37f3b830fe0fe93923`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- pkgsCross.aarch64-multiplatform.ddclient (fix incoming in followup pr :)

  ✅ 2 packages built:

- pkgsCross.aarch64-multiplatform.perlPackages.JSONPP (pkgsCross.aarch64-multiplatform.perl5Packages.JSONPP)
- pkgsCross.aarch64-multiplatform.sslmate

---

pkgsCross.aarch64-multiplatform.ddclient
<pre>checking for a BSD-compatible install... /nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/bin/install -c
checking whether sleep supports fractional seconds... yes
checking filesystem timestamp resolution... 0.01
checking whether build environment is sane... yes
checking for aarch64-unknown-linux-gnu-strip... aarch64-unknown-linux-gnu-strip
checking for a race-free mkdir -p... /nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking xargs -n works... yes
checking whether UID &#x27;1000&#x27; is supported by ustar format... yes
checking whether GID &#x27;100&#x27; is supported by ustar format... yes
checking how to create a ustar tar archive... gnutar
checking for find... /nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/bin/find
checking for curl... /nix/store/bx3rs81wwi6r6q8ygvs9jwdd6q24j2vd-curl-8.23.0-bin/bin/curl
checking whether perl executable path has been provided... /nix/store/4qryxxdvplkxsfd9nwb1x3vzpw6949ls-perl-aarch64-unknown-linux-gnu-5.42.3-env/bin/perl
checking for a sed that does not truncate output... /nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/bin/sed
checking for grep that handles long lines and -e... /nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/bin/grep
checking for perl version...
configure: error: Perl 5.10.1 or newer not found</pre>
