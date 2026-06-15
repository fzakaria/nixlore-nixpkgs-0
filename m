From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resholve.mkDerivation: set `strictDeps` & `__structuredAttrs` to true
Date: Mon, 15 Jun 2026 16:36:03 +0000
Message-ID: <521001.c4710117073@nixpkgs.nixlore.dev>
In-Reply-To: <521001@nixpkgs.nixlore.dev>
References: <521001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521001#issuecomment-4710117073
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`7095f96`](https://github.com/Defelo/nixpkgs-review-gha/commit/7095f966ab4fc67ccf3e487ae3c0ce4ab45d4874))

Command: `nixpkgs-review pr 521001 -a resholve.tests`
Commit: [`ea7a8c3fe96efa95784b1e2d39646f9e9970e811`](https://github.com/NixOS/nixpkgs/commit/ea7a8c3fe96efa95784b1e2d39646f9e9970e811) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea7a8c3fe96efa95784b1e2d39646f9e9970e811..pull/521001/head))
Merge: [`8fa2db2f42e09ee2b9772065c22042e9068a839d`](https://github.com/NixOS/nixpkgs/commit/8fa2db2f42e09ee2b9772065c22042e9068a839d)

Logs: https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/27560066602/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 43 packages built:

- aaxtomp3 (resholve.tests.aaxtomp3)
- arch-install-scripts (resholve.tests.arch-install-scripts)
- bash-preexec
- bashup-events32 (resholve.tests.bashup-events32)
- bashup-events44
- bats (resholve.tests.bats)
- crypt4gh (python313Packages.crypt4gh)
- dgoss (resholve.tests.dgoss)
- git-ftp (resholve.tests.git-ftp)
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- lixPackageSets.git.nix-direnv
- lixPackageSets.latest.nix-direnv (lixPackageSets.lix_2_95.nix-direnv)
- lixPackageSets.stable.nix-direnv (lixPackageSets.lix_2_94.nix-direnv)
- locate-dominating-file (resholve.tests.locate-dominating-file)
- mons (resholve.tests.mons)
- msmtp (resholve.tests.msmtp)
- nix-direnv (resholve.tests.nix-direnv)
- packcc
- pdf2odt (resholve.tests.pdf2odt)
- pdfmm
- pihole
- pihole-web
- python314Packages.crypt4gh
- resholve.tests.cli
- resholve.tests.lesspipe
- resholve.tests.loreOverrides
- resholve.tests.module1
- resholve.tests.module2
- resholve.tests.module3
- resholve.tests.resholvedScript
- resholve.tests.resholvedScriptBin
- resholve.tests.resholvedScriptBinNone
- resholve.tests.s0ix-selftest-tool
- shunit2 (resholve.tests.shunit2)
- unix-privesc-check (resholve.tests.unix-privesc-check)
- wgnord (resholve.tests.wgnord)
- wsl-vpnkit (resholve.tests.wsl-vpnkit)
- resholve.tests.xdg-utils
- yadm (resholve.tests.yadm)
- zxfer (resholve.tests.zxfer)
- scap-security-guide

---
### `aarch64-linux`

  :white_check_mark: 42 packages built:

- aaxtomp3 (resholve.tests.aaxtomp3)
- arch-install-scripts (resholve.tests.arch-install-scripts)
- bash-preexec
- bashup-events32 (resholve.tests.bashup-events32)
- bashup-events44
- bats (resholve.tests.bats)
- crypt4gh (python313Packages.crypt4gh)
- dgoss (resholve.tests.dgoss)
- git-ftp (resholve.tests.git-ftp)
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- lixPackageSets.git.nix-direnv
- lixPackageSets.latest.nix-direnv (lixPackageSets.lix_2_95.nix-direnv)
- lixPackageSets.stable.nix-direnv (lixPackageSets.lix_2_94.nix-direnv)
- locate-dominating-file (resholve.tests.locate-dominating-file)
- mons (resholve.tests.mons)
- msmtp (resholve.tests.msmtp)
- nix-direnv (resholve.tests.nix-direnv)
- packcc
- pdf2odt (resholve.tests.pdf2odt)
- pdfmm
- pihole
- pihole-web
- python314Packages.crypt4gh
- resholve.tests.cli
- resholve.tests.lesspipe
- resholve.tests.loreOverrides
- resholve.tests.module1
- resholve.tests.module2
- resholve.tests.module3
- resholve.tests.resholvedScript
- resholve.tests.resholvedScriptBin
- resholve.tests.resholvedScriptBinNone
- shunit2 (resholve.tests.shunit2)
- unix-privesc-check (resholve.tests.unix-privesc-check)
- wgnord (resholve.tests.wgnord)
- wsl-vpnkit (resholve.tests.wsl-vpnkit)
- resholve.tests.xdg-utils
- yadm (resholve.tests.yadm)
- zxfer (resholve.tests.zxfer)
- scap-security-guide

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- packcc
- pdfmm

  :white_check_mark: 28 packages built:

- aaxtomp3 (resholve.tests.aaxtomp3)
- bash-preexec
- bashup-events32 (resholve.tests.bashup-events32)
- bashup-events44
- bats (resholve.tests.bats)
- crypt4gh (python313Packages.crypt4gh)
- git-ftp (resholve.tests.git-ftp)
- lixPackageSets.git.nix-direnv
- lixPackageSets.latest.nix-direnv (lixPackageSets.lix_2_95.nix-direnv)
- lixPackageSets.stable.nix-direnv (lixPackageSets.lix_2_94.nix-direnv)
- locate-dominating-file (resholve.tests.locate-dominating-file)
- mons (resholve.tests.mons)
- msmtp (resholve.tests.msmtp)
- nix-direnv (resholve.tests.nix-direnv)
- pdf2odt (resholve.tests.pdf2odt)
- python314Packages.crypt4gh
- resholve.tests.cli
- resholve.tests.lesspipe
- resholve.tests.loreOverrides
- resholve.tests.module1
- resholve.tests.module2
- resholve.tests.module3
- resholve.tests.resholvedScript
- resholve.tests.resholvedScriptBin
- resholve.tests.resholvedScriptBinNone
- shunit2 (resholve.tests.shunit2)
- resholve.tests.xdg-utils
- yadm (resholve.tests.yadm)
