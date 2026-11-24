From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-mockery: 3.9.1 -> 3.9.2
Date: Tue, 24 Nov 2026 04:55:41 +0000
Message-ID: <592347.c7122464863@nixpkgs.nixlore.dev>
In-Reply-To: <592347@nixpkgs.nixlore.dev>
References: <592347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592347#issuecomment-7122464863
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592347`
Commit: [`5d7447369bfe65537b8f6195ca84ece2d0088881`](https://github.com/NixOS/nixpkgs/commit/5d7447369bfe65537b8f6195ca84ece2d0088881) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5d7447369bfe65537b8f6195ca84ece2d0088881..pull/592347/head))
Merge: [`7f3cb646055e6aa38465330b93739763ec438d1d`](https://github.com/NixOS/nixpkgs/commit/7f3cb646055e6aa38465330b93739763ec438d1d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45327955684/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gz2b2iihgfzllr4vsg99fsq2cib0gbcn-sesh-2.34.0 \
  /nix/store/s0q08zv7ndqpd4bxrgzqya3w8kwyf8r7-go-mockery-3.9.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a6n15srkgcsl4qjzllhdacigrw5qbc18-go-mockery-3.9.2 \
  /nix/store/3an6zc3s1pyi8bbdvj1bwxajyxwazp16-sesh-2.34.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/506gb62h5w6ncc87lzsxrafz8plpcphn-sesh-2.34.0 \
  /nix/store/r9bkwi9vq0ivzbznnx00v2iv3zimr30a-go-mockery-3.9.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- go-mockery
- sesh

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- go-mockery
- sesh

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- go-mockery
- sesh
