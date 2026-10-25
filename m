From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check50: 3.4.0 -> 3.5.1
Date: Sun, 25 Oct 2026 02:22:54 +0000
Message-ID: <576045.c6392412833@nixpkgs.nixlore.dev>
In-Reply-To: <576045@nixpkgs.nixlore.dev>
References: <576045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576045#issuecomment-6392412833
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576045`
Commit: [`8064bc60cc82cf7d0da1c45b48fcbd5d0222012e`](https://github.com/NixOS/nixpkgs/commit/8064bc60cc82cf7d0da1c45b48fcbd5d0222012e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8064bc60cc82cf7d0da1c45b48fcbd5d0222012e..pull/576045/head))
Merge: [`bea5d4ce94d1741e7228090ba9fc706eaa62810b`](https://github.com/NixOS/nixpkgs/commit/bea5d4ce94d1741e7228090ba9fc706eaa62810b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40153217322/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2v6crxkc8gjiq138p9x091kihyn9lnqk-check50-3.5.0-dist \
  /nix/store/fzfbawx3syvd6gp9ba1gsyp1bwasapq0-check50-3.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/63qjzb84kdyb0i5h1qn4qrxw255rw3jr-check50-3.5.0-dist \
  /nix/store/ssz9ij9klpykv33j6rd74a8dxqbaaihk-check50-3.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- check50

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- check50

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- check50
