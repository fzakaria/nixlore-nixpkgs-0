From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] radicle-httpd: 0.23.0 -> 0.24.0
Date: Thu, 26 Feb 2026 18:08:46 +0000
Message-ID: <494435.c3968316550@nixpkgs.nixlore.dev>
In-Reply-To: <494435@nixpkgs.nixlore.dev>
References: <494435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494435#issuecomment-3968316550
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494435 -a radicle-httpd.tests`
Commit: [`7f9492cab8993b41196e0a2199d58b65a37897bf`](https://github.com/NixOS/nixpkgs/commit/7f9492cab8993b41196e0a2199d58b65a37897bf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f9492cab8993b41196e0a2199d58b65a37897bf..pull/494435/head))
Merge: [`099bf16f493b07a6eb5102cf5780f70e66531665`](https://github.com/NixOS/nixpkgs/commit/099bf16f493b07a6eb5102cf5780f70e66531665)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/22454495570

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-494435-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/v3w0n84y2d55idhj1b5cxxfb2ivmm9ak-radicle-explorer-0.24.0 \
  /nix/store/c7crg94l49pc7av8hfld1aq0iir3hf7z-radicle-httpd-0.24.0 \
  /nix/store/iyazc39w1711asjasvckf29bdw765ym4-vm-test-run-radicle
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-494435-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/clp95bqn7bdgmrjynwq11h3fdpqi9k37-radicle-explorer-0.24.0 \
  /nix/store/gi1cpqmli7jcj1d6ab3zsnrjbvm6psbk-radicle-httpd-0.24.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-494435-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/by3n78dir27w4mfzwj35qw7cb3jr6gc0-radicle-explorer-0.24.0 \
  /nix/store/k57jf611bxkxaabwybqs0rl9bmq1a49h-radicle-httpd-0.24.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- radicle-explorer
- radicle-httpd
- radicle-httpd.tests.radicle

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd

  :grey_question: 1 package not supported by the current system:

- radicle-httpd.tests.radicle

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd

  :grey_question: 1 package not supported by the current system:

- radicle-httpd.tests.radicle
