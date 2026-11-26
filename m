From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llama-index-vector-stores-postgres: 0.9.0 -> 0.10.0
Date: Thu, 26 Nov 2026 01:30:02 +0000
Message-ID: <593313.c7179832546@nixpkgs.nixlore.dev>
In-Reply-To: <593313@nixpkgs.nixlore.dev>
References: <593313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593313#issuecomment-7179832546
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593313`
Commit: [`1d5c426bc0e237d172d0d69a9afec13651aecb72`](https://github.com/NixOS/nixpkgs/commit/1d5c426bc0e237d172d0d69a9afec13651aecb72) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1d5c426bc0e237d172d0d69a9afec13651aecb72..pull/593313/head))
Merge: [`9c4ac336961fcd276be772c7aebd346ef9b890b3`](https://github.com/NixOS/nixpkgs/commit/9c4ac336961fcd276be772c7aebd346ef9b890b3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45735642024/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bggq7avxyxxz0vsc9aam8gqqs08gcak5-python3.13-llama-index-vector-stores-postgres-0.10.0-dist \
  /nix/store/j4l3kh9cl6dxv33lc1mg69iba68iqi46-python3.14-llama-index-vector-stores-postgres-0.10.0 \
  /nix/store/smas6x07jc63fpigz5rh8n2c62y03lqc-python3.14-llama-index-vector-stores-postgres-0.10.0-dist \
  /nix/store/4fw7cqhsqswribha9xmv9zk7dig556d1-python3.13-llama-index-vector-stores-postgres-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bd1wrq1iqarvyw4r0nr747522nli9568-python3.14-llama-index-vector-stores-postgres-0.10.0 \
  /nix/store/57b774xbizc758cvachlwy5i1q2lfmzn-python3.13-llama-index-vector-stores-postgres-0.10.0-dist \
  /nix/store/jzqspzab060k0w0n7lg0wav3kk8x6qzb-python3.13-llama-index-vector-stores-postgres-0.10.0 \
  /nix/store/ly3snh1914v1pivlniqkgn627yi3nfp6-python3.14-llama-index-vector-stores-postgres-0.10.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mnsaazfrn24d95ywxkdnhmdvigvp2vj2-python3.13-llama-index-vector-stores-postgres-0.10.0 \
  /nix/store/q8rwbphi7zg1v7lld6yx54mliwj3i79q-python3.14-llama-index-vector-stores-postgres-0.10.0-dist \
  /nix/store/zx8m03f8rg64xgscd9l3hl9dbiqg7fh4-python3.13-llama-index-vector-stores-postgres-0.10.0-dist \
  /nix/store/6xngllxaf03n7al3b8m75m7sfqfjqycf-python3.14-llama-index-vector-stores-postgres-0.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.llama-index-vector-stores-postgres
- python314Packages.llama-index-vector-stores-postgres
