From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {,nixos/}postfix: remove setgid from sendmail wrapper, remove mailq wrapper
Date: Fri, 09 Oct 2026 00:10:36 +0000
Message-ID: <570671.c6071551794@nixpkgs.nixlore.dev>
In-Reply-To: <570671@nixpkgs.nixlore.dev>
References: <570671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570671#issuecomment-6071551794
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8d5c5bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/8d5c5bd327a182770c4c97f91d7e5c36455803d4))

Command: `nixpkgs-review pr 570671 --tests`
Commit: [`56b46d7b1b902f61fd3025adbdd281529382c5ee`](https://github.com/NixOS/nixpkgs/commit/56b46d7b1b902f61fd3025adbdd281529382c5ee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/56b46d7b1b902f61fd3025adbdd281529382c5ee..pull/570671/head))
Merge: [`b1f4aa5c16650704dc2c6c10787e164676075bf6`](https://github.com/NixOS/nixpkgs/commit/b1f4aa5c16650704dc2c6c10787e164676075bf6)

Triggered by @rntpts (325411005)
Logs: https://github.com/rntpts/nixpkgs-review-gha/actions/runs/37862440035/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/fdkiqdsna4c2an8jm6z7sgkb0g14h4pa-python3.14-mailman-3.3.10 \
  /nix/store/v3zhf7xjg011hzcni8qllji5lj3fp4pb-postfix-3.11.7 \
  /nix/store/r8rxj5cq08avp7k5vpk4vpwvwips326b-vm-test-run-postfix \
  /nix/store/mka0bzqkpp4k7dyf1gqkhq02znx2vm8c-vm-test-run-postfix \
  /nix/store/brlgqzngvxg1252cks0fzqdarzjx8qam-python3.14-mailman-hyperkitty-1.2.1-dist \
  /nix/store/n01r7mvsx6rkshflnng6mlb7s3xdrnni-vm-test-run-mailman \
  /nix/store/7n8qpj569xss5nvm82kmpb00l345f4yj-python3.14-mailman-hyperkitty-1.2.1 \
  /nix/store/dw7k86afginjri9pyz320m6wxygpr4bm-python3.14-mailman-3.3.10-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/fjl63k57z70lj0i4pl0r7scmzscf4sri-python3.14-mailman-hyperkitty-1.2.1 \
  /nix/store/yl1jcbzipmvx9hpscz9mp42qd7k2g8kk-python3.14-mailman-3.3.10-dist \
  /nix/store/452fa80k44kvzj2zx0rfn0z1xrj1d98d-python3.14-mailman-hyperkitty-1.2.1-dist \
  /nix/store/xz55l7z0nay7ywy9hfkplr3m2vm51chi-postfix-3.11.7 \
  /nix/store/q6nv75dwz89v0d664pqscxnjd06gnr4d-python3.14-mailman-3.3.10
```
---
### `x86_64-linux`
:fast_forward: 2 packages marked as broken and skipped:

- nixos-install-tools.tests.nixos-tests.switchFromByAttrToFlake
- nixos-install-tools.tests.nixos-tests.switchToByAttr
:fast_forward: 39 packages blacklisted:

- nixos-install-tools
- nixos-install-tools.tests.nixos-install-help
- nixos-install-tools.tests.nixos-tests.bcache
- nixos-install-tools.tests.nixos-tests.bcachefsEncrypted
- nixos-install-tools.tests.nixos-tests.bcachefsMulti
- nixos-install-tools.tests.nixos-tests.bcachefsSimple
- nixos-install-tools.tests.nixos-tests.btrfsSimple
- nixos-install-tools.tests.nixos-tests.btrfsSubvolDefault
- nixos-install-tools.tests.nixos-tests.btrfsSubvolEscape
- nixos-install-tools.tests.nixos-tests.btrfsSubvols
- nixos-install-tools.tests.nixos-tests.clevisBcachefs
- nixos-install-tools.tests.nixos-tests.clevisBcachefsFallback
- nixos-install-tools.tests.nixos-tests.clevisLuksFallback
- nixos-install-tools.tests.nixos-tests.clevisLuks
- nixos-install-tools.tests.nixos-tests.clevisZfs
- nixos-install-tools.tests.nixos-tests.clevisZfsParentDataset
- nixos-install-tools.tests.nixos-tests.clevisZfsFallback
- nixos-install-tools.tests.nixos-tests.encryptedFSWithKeyfile
- nixos-install-tools.tests.nixos-tests.clevisZfsParentDatasetFallback
- nixos-install-tools.tests.nixos-tests.fullDiskEncryption
- nixos-install-tools.tests.nixos-tests.luksroot
- nixos-install-tools.tests.nixos-tests.grubCryptodiskLegacyBios
- nixos-install-tools.tests.nixos-tests.luksroot-format1
- nixos-install-tools.tests.nixos-tests.luksroot-format2
- nixos-install-tools.tests.nixos-tests.lvm
- nixos-install-tools.tests.nixos-tests.separateBootFat
- nixos-install-tools.tests.nixos-tests.separateBoot
- nixos-install-tools.tests.nixos-tests.separateBootZfs
- nixos-install-tools.tests.nixos-tests.simple
- nixos-install-tools.tests.nixos-tests.simpleLabels
- nixos-install-tools.tests.nixos-tests.simpleProvided
- nixos-install-tools.tests.nixos-tests.simpleUefiGrub
- nixos-install-tools.tests.nixos-tests.simpleSpecialised
- nixos-install-tools.tests.nixos-tests.simpleUefiGrubSpecialisation
- nixos-install-tools.tests.nixos-tests.simpleUefiSystemdBoot
- nixos-install-tools.tests.nixos-tests.switchToFlake
- nixos-install-tools.tests.nixos-tests.swraid
- nixos-install-tools.tests.nixos-tests.zfsroot
- tests.nixos-functions.nixos-test
:white_check_mark: 3 tests built:

- mailman.tests.mailman (mailmanPackages.mailman.tests.mailman, mailman-hyperkitty.tests.mailman, mailmanPackages.mailman-hyperkitty.tests.mailman)
- postfix.tests.postfix-raise-smtpd-tls-security-level
- postfix.tests.postfix
:white_check_mark: 3 packages built:

- mailman (mailmanPackages.mailman)
- mailman-hyperkitty (mailmanPackages.mailman-hyperkitty)
- postfix

---
### `aarch64-linux`
:fast_forward: 7 packages blacklisted:

- nixos-install-tools
- nixos-install-tools.tests.nixos-install-help
- nixos-install-tools.tests.nixos-tests.fullDiskEncryption
- nixos-install-tools.tests.nixos-tests.simpleUefiGrub
- nixos-install-tools.tests.nixos-tests.simpleUefiGrubSpecialisation
- nixos-install-tools.tests.nixos-tests.simpleUefiSystemdBoot
- tests.nixos-functions.nixos-test
:white_check_mark: 3 packages built:

- mailman (mailmanPackages.mailman)
- mailman-hyperkitty (mailmanPackages.mailman-hyperkitty)
- postfix
:grey_question: 3 packages not supported on this runner:

- mailman.tests.mailman (mailmanPackages.mailman.tests.mailman, mailmanPackages.mailman-hyperkitty.tests.mailman, mailman-hyperkitty.tests.mailman)
- postfix.tests.postfix
- postfix.tests.postfix-raise-smtpd-tls-security-level
