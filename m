From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] gradle: set to gradle_9
Date: Tue, 20 Oct 2026 05:23:18 +0000
Message-ID: <558158.c6284043260@nixpkgs.nixlore.dev>
In-Reply-To: <558158@nixpkgs.nixlore.dev>
References: <558158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558158#issuecomment-6284043260
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 558158`
Commit: [`4e8db6b64a7718827321ce1dca0e9efb43366c9e`](https://github.com/NixOS/nixpkgs/commit/4e8db6b64a7718827321ce1dca0e9efb43366c9e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4e8db6b64a7718827321ce1dca0e9efb43366c9e..pull/558158/head))
Merge: [`d3d6db7a1e883f75ec6bafa714e923209973b8df`](https://github.com/NixOS/nixpkgs/commit/d3d6db7a1e883f75ec6bafa714e923209973b8df)

Triggered by @eveeifyeve (88671402)
Logs: https://github.com/eveeifyeve/nixpkgs-review-gha/actions/runs/39365966044/attempts/1

---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:x: 4 packages failed to build:

- corretto11 (javaPackages.compiler.corretto11)
- ghidra-extensions.kaiju
- corretto17 (javaPackages.compiler.corretto17)
- runelite
:white_check_mark: 22 packages built:

- corretto25 (javaPackages.compiler.corretto25)
- fastddsgen
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.gnudisassembler
- ghidra-extensions.lightkeeper
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.reva
- ghidra-extensions.sleighdevtools
- groovy-language-server
- corretto21 (javaPackages.compiler.corretto21)
- jextract
- kotlin-language-server
- mindustry
- mindustry-server
- mindustry-wayland
- nixpkgs-manual
- umple
- umple-lsp

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:x: 4 packages failed to build:

- corretto11 (javaPackages.compiler.corretto11)
- ghidra-extensions.kaiju
- corretto17 (javaPackages.compiler.corretto17)
- runelite
:white_check_mark: 20 packages built:

- corretto25 (javaPackages.compiler.corretto25)
- fastddsgen
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.gnudisassembler
- ghidra-extensions.lightkeeper
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.reva
- ghidra-extensions.sleighdevtools
- groovy-language-server
- corretto21 (javaPackages.compiler.corretto21)
- jextract
- kotlin-language-server
- mindustry-server
- nixpkgs-manual
- umple
- umple-lsp

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 14 packages failed to build:

- fastddsgen
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.kaiju
- ghidra-extensions.lightkeeper
- ghidra-extensions.ret-sync
- ghidra-extensions.reva
- groovy-language-server
- jextract
- mindustry-server
- umple
- umple-lsp
:white_check_mark: 4 packages built:

- ghidra-extensions.machinelearning
- ghidra-extensions.sleighdevtools
- kotlin-language-server
- nixpkgs-manual
