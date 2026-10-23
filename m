From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ticcutils: 0.37 -> 0.38
Date: Fri, 23 Oct 2026 09:20:16 +0000
Message-ID: <554349.c6361670831@nixpkgs.nixlore.dev>
In-Reply-To: <554349@nixpkgs.nixlore.dev>
References: <554349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554349#issuecomment-6361670831
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554349`
Commit: [`81d2c15af973ffa1364445627f91a70175089962`](https://github.com/NixOS/nixpkgs/commit/81d2c15af973ffa1364445627f91a70175089962) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/81d2c15af973ffa1364445627f91a70175089962..pull/554349/head))
Merge: [`d3279a43874fdecdec750251836f5926e1885fa0`](https://github.com/NixOS/nixpkgs/commit/d3279a43874fdecdec750251836f5926e1885fa0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39930233656/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gcnyx0gwkspx93g7sqzxjhs878261arx-frog-0.34 \
  /nix/store/1max6iarvcq86wkv9xmlp0w4b92yggih-mbt-3.12 \
  /nix/store/f1r7arriykf1dnbaq12g1jwwxbnk424i-libfolia-2.22 \
  /nix/store/xs56ai4zllkc45nzwp3p1d0mg73cqxqj-timbl-6.11 \
  /nix/store/76dx1d5xgfbmp8aav77zdbl2jyg0p6fw-timblserver-1.19 \
  /nix/store/0l5hr03zfpr3kzmi6virk7jz0b2d222z-ucto-0.36 \
  /nix/store/w8vg7mrwd6h37marb51zfwvmdlk0p3jr-ticcutils-0.38
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j5mil7jfrd1hi85bcn5wjj9d34hwwgjn-frog-0.34 \
  /nix/store/v4kbjl5z9bgfmsdd5z8lhwggv7fcw6sw-timblserver-1.19 \
  /nix/store/7mpffljca51wla8qzb0v5mqqlyvww7cs-ucto-0.36 \
  /nix/store/3w6529cfm0k8h383zlbayjf9ic05mm96-mbt-3.12 \
  /nix/store/49ixz1gvmrnv79dmmblsjjzqn3a76agr-timbl-6.11 \
  /nix/store/6f434f8xnm1jmszvw3bphnqg72a8pasm-ticcutils-0.38 \
  /nix/store/j5zkhz9424asvq2dpz5bd6nfgrkfpf3p-libfolia-2.22
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/di152ixp0ab4719bfcawfbf4jl0xnq9l-frog-0.34 \
  /nix/store/0wjcwfb6ra7x3avi4b2k2c9wkk4fxxgv-timblserver-1.19 \
  /nix/store/327kzr2xn3fh2ajayblldb1k7p3q14n3-ticcutils-0.38 \
  /nix/store/ghd7vb56iv784qbd6k2yxczvzc156qfs-libfolia-2.22 \
  /nix/store/8lm13h0h6cilkf4jzi2zd5r2pdxiyyfk-mbt-3.12 \
  /nix/store/m3v3mpxjf3i5rf1pg9hcv1ws8vz3v00q-timbl-6.11 \
  /nix/store/is0jrbv8y0biavanddp30qp4caymv6y1-ucto-0.36
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- libfolia
- ticcutils
- timbl
- frog
- ucto
- mbt
- timblserver

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- frog
- ticcutils
- timbl
- timblserver
- ucto
- mbt
- libfolia

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- frog
- libfolia
- mbt
- ticcutils
- timbl
- timblserver
- ucto
