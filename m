From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alt-ergo: 2.6.3 -> 2.6.4
Date: Fri, 23 Oct 2026 01:09:22 +0000
Message-ID: <560967.c6354939093@nixpkgs.nixlore.dev>
In-Reply-To: <560967@nixpkgs.nixlore.dev>
References: <560967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560967#issuecomment-6354939093
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 560967`
Commit: [`5f572e0722adadde0b06dc7f003dbd727531ef3a`](https://github.com/NixOS/nixpkgs/commit/5f572e0722adadde0b06dc7f003dbd727531ef3a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5f572e0722adadde0b06dc7f003dbd727531ef3a..pull/560967/head))
Merge: [`24a355423a6a2abd6d294d17912eee2add008af4`](https://github.com/NixOS/nixpkgs/commit/24a355423a6a2abd6d294d17912eee2add008af4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39881343742/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1v9d83jzvgcqcy749q3ynbqgj59jfjqz-ocaml5.5.1-alt-ergo-2.6.4-bin \
  /nix/store/vb60s6mafp5529dbb020wlskk6fq8j17-ocaml5.5.1-alt-ergo-2.6.4 \
  /nix/store/jcvf45dijbjq5s4x111kpmlclg1yllvv-ocaml5.5.1-why3find-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pzc8dz0bhaa80f2pqcaj7grmf3vphsn9-ocaml5.5.1-why3find-1.3.0 \
  /nix/store/likazxs9jnqsrgzjw3n30awq2mqcm9ni-ocaml5.5.1-alt-ergo-2.6.4 \
  /nix/store/0l3hkn8y8fyg304llya7791af92wkfvl-ocaml5.5.1-alt-ergo-2.6.4-bin
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k1ys7q9ya2973pncgdv0zjz15q7cilby-ocaml5.5.1-alt-ergo-2.6.4 \
  /nix/store/3g602pz0hxl6i9bxqidnc2c5lw5h5k3i-ocaml5.5.1-why3find-1.3.0 \
  /nix/store/s5rihwqvp69dnl22wc9i4ghbvkmaj8hv-ocaml5.5.1-alt-ergo-2.6.4-bin
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- alt-ergo
- why3find

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- alt-ergo
- why3find

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- alt-ergo
- why3find
