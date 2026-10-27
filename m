From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unified-memory-framework: fix check phase
Date: Tue, 27 Oct 2026 05:09:46 +0000
Message-ID: <578908.c6434297178@nixpkgs.nixlore.dev>
In-Reply-To: <578908@nixpkgs.nixlore.dev>
References: <578908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578908#issuecomment-6434297178
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 578908`
Commit: [`04bcf623a00a231631b125e6ff31d7285edff47b`](https://github.com/NixOS/nixpkgs/commit/04bcf623a00a231631b125e6ff31d7285edff47b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/04bcf623a00a231631b125e6ff31d7285edff47b..pull/578908/head))
Merge: [`0ab2033c957b7a059bb4067b3d793506b1120fbf`](https://github.com/NixOS/nixpkgs/commit/0ab2033c957b7a059bb4067b3d793506b1120fbf)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/40399791760

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-578908-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/wg53phl7f8sj9hgpff8h2j3z18ak7s8r-unified-memory-framework-1.2.0
```
---
### `x86_64-linux`

  :x: 6 packages failed to build:

- blender-oneapi
- generic-sycl-components
- intel-llvm
- intelLlvmStdenv
- oneMath
- onedpl

  :white_check_mark: 1 package built:

- unified-memory-framework

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- unified-memory-framework
