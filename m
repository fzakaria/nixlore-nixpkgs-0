From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 12.11.2 -> 12.11.3
Date: Sun, 29 Nov 2026 09:51:30 +0000
Message-ID: <594946.c7254045073@nixpkgs.nixlore.dev>
In-Reply-To: <594946@nixpkgs.nixlore.dev>
References: <594946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594946#issuecomment-7254045073
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 594946 --tests`
Commit: [`c466c49480a1220a5d6f9ed932bd2e69436583c6`](https://github.com/NixOS/nixpkgs/commit/c466c49480a1220a5d6f9ed932bd2e69436583c6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c466c49480a1220a5d6f9ed932bd2e69436583c6..pull/594946/head))
Merge: [`013046adb737f6f0778ee8994fd0c1cf3fa5967f`](https://github.com/NixOS/nixpkgs/commit/013046adb737f6f0778ee8994fd0c1cf3fa5967f)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/46248473037/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/k2kcbi2n8vczq9ad3bj76yng099442c7-vm-test-run-additionalFiles-ng \
  /nix/store/12s6sry09y7dnyg5c2c65zn5x95hbgkv-vm-test-run-checksum-ng \
  /nix/store/555nrc2l62nqmp3g0by87k1l6ihil5lb-vm-test-run-uefi-ng \
  /nix/store/aqyk7k8mwbjlrlwz4c48q95jmfzvjkdr-vm-test-run-secureBoot \
  /nix/store/j37j5r9yi7hdcbyvyxnp76pl44w8y8km-vm-test-run-stableEntry \
  /nix/store/rd38q7a9fs0hxnfihyqs3mplvf9fyil9-vm-test-run-distroName-ng \
  /nix/store/xjkzwd8g8gbrkp264qk4v4k481vdvw2v-vm-test-run-checksum \
  /nix/store/0vjasavaydpjikryzlikypc7nbvlw5z7-limine-12.11.3-dev \
  /nix/store/7mvlar0z4dqhbiqgx6y1pjbpbkk1zrkm-vm-test-run-specialisations \
  /nix/store/q4zfia76gn1scdvfcmdrinx9s7ranjnk-limine-12.11.3 \
  /nix/store/9s9hgi4qplqzqbhw1p9bsrixzlscyf0r-vm-test-run-bios \
  /nix/store/sdk0q2rsby5s89pnia63s9lagyajjlj5-vm-test-run-bios-ng \
  /nix/store/ixrynybbf8f8ds2jiqsxh4sqmj1srq67-limine-12.11.3-dev \
  /nix/store/nlbfpsf1qkcfb3kxsrxk9xy7c80xzh4l-limine-12.11.3-man \
  /nix/store/1a9rv27a3lj22mpyv7pvrih087zaccyc-vm-test-run-uefi \
  /nix/store/1kwhskwkl9hlpny4x7ndvk0pnsicigds-vm-test-run-distroName \
  /nix/store/5ls2vjhbr7h7cqx264fdf8bv3xgjd412-limine-12.11.3-doc \
  /nix/store/51wfyfqzw6yk8yz673n33wdlbmm84272-vm-test-run-secureBoot-ng \
  /nix/store/7c7r89szsb7i205ysa2g9ihqzpwrdr0k-limine-12.11.3-doc \
  /nix/store/ifkqv8zqy7szs0q7r9chs9nk51d7841z-vm-test-run-specialisations-ng \
  /nix/store/7a8syqz266gmyxgag4vf5z6446pdcj63-limine-12.11.3 \
  /nix/store/3wqjz9k41x4bc9svmrn2gm5sh0qj48xd-vm-test-run-stableEntry-ng \
  /nix/store/98p1lg96iviqjscknb9adjw1jmhwkl3v-vm-test-run-additionalFiles \
  /nix/store/irw46xpfngkwfdddk1040afkgbgkvlim-limine-12.11.3-man
```
---
### `x86_64-linux`
:white_check_mark: 16 tests built:

- limine.tests.bios (limine-full.tests.bios)
- limine.tests.checksum (limine-full.tests.checksum)
- limine.tests.additionalFiles (limine-full.tests.additionalFiles)
- limine.tests.distroName (limine-full.tests.distroName)
- limine.tests.ng.bios (limine-full.tests.ng.bios)
- limine.tests.ng.checksum (limine-full.tests.ng.checksum)
- limine.tests.ng.distroName (limine-full.tests.ng.distroName)
- limine.tests.ng.additionalFiles (limine-full.tests.ng.additionalFiles)
- limine.tests.ng.secureBoot (limine-full.tests.ng.secureBoot)
- limine.tests.ng.specialisations (limine-full.tests.ng.specialisations)
- limine.tests.ng.uefi (limine-full.tests.ng.uefi)
- limine.tests.ng.stableEntry (limine-full.tests.ng.stableEntry)
- limine.tests.secureBoot (limine-full.tests.secureBoot)
- limine.tests.specialisations (limine-full.tests.specialisations)
- limine.tests.stableEntry (limine-full.tests.stableEntry)
- limine.tests.uefi (limine-full.tests.uefi)
:white_check_mark: 2 packages built:

- limine-full
- limine
