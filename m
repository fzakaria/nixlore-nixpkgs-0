From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: disable daemon_auto_start
Date: Sat, 26 Sep 2026 06:09:58 +0000
Message-ID: <567051.c5843780043@nixpkgs.nixlore.dev>
In-Reply-To: <567051@nixpkgs.nixlore.dev>
References: <567051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567051#issuecomment-5843780043
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 567051`
Commit: [`dfd9ad2abfb21fc977f2fe636af8f0d18c0b0d60`](https://github.com/NixOS/nixpkgs/commit/dfd9ad2abfb21fc977f2fe636af8f0d18c0b0d60) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dfd9ad2abfb21fc977f2fe636af8f0d18c0b0d60..pull/567051/head))
Merge: [`4a71661ce3f2c039bd4f8e038453efed3b32fa93`](https://github.com/NixOS/nixpkgs/commit/4a71661ce3f2c039bd4f8e038453efed3b32fa93)

Triggered by @Prince213 (25235514)
Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/36218657978/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://prince213.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    prince213.cachix.org-1:/IaNJqdZLM9GDpvGnsTAu2t+I9jbKzM5ZElQUz+9JXw=
  ' \
  /nix/store/h3kn0prvc031nmnq82xj58860lbzjn54-codex-acp-1.12.0 \
  /nix/store/jn8s35y5myavrsbc7566wxk335rw9lh7-codex-0.157.0 \
  /nix/store/72jff7r50qsb58i4a42n4qz22vxh0xkb-t3code-0.0.42
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://prince213.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    prince213.cachix.org-1:/IaNJqdZLM9GDpvGnsTAu2t+I9jbKzM5ZElQUz+9JXw=
  ' \
  /nix/store/cq812fnlv1kxrd62z9faqgskqc55kaia-codex-0.157.0 \
  /nix/store/dqlqgmyrhwpqnw2yrgnz2ps384iggdh8-t3code-0.0.42 \
  /nix/store/ppk7bj7h6db92rrgbrbzk1b4r84f8dgv-codex-acp-1.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://prince213.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    prince213.cachix.org-1:/IaNJqdZLM9GDpvGnsTAu2t+I9jbKzM5ZElQUz+9JXw=
  ' \
  /nix/store/8z04f97r8vj1f27yzmim22zb7mbcw56n-codex-0.157.0 \
  /nix/store/vhn5xcaa35dxy0kkcfxfz9arw7cb4mya-codex-acp-1.12.0 \
  /nix/store/xf01gbmrgjz4w06clgkhxy3xqpni0gcc-t3code-0.0.42
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- codex
- codex-acp
- t3code

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- codex
- codex-acp
- t3code

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- codex
- codex-acp
- t3code
