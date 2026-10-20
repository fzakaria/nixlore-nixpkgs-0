From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mautrix-signal: 26.09 -> 26.10
Date: Tue, 20 Oct 2026 04:56:38 +0000
Message-ID: <574898.c6283720635@nixpkgs.nixlore.dev>
In-Reply-To: <574898@nixpkgs.nixlore.dev>
References: <574898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574898#issuecomment-6283720635
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574898`
Commit: [`24866646ca4256e913c80e214fb4fc8e2d036291`](https://github.com/NixOS/nixpkgs/commit/24866646ca4256e913c80e214fb4fc8e2d036291) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/24866646ca4256e913c80e214fb4fc8e2d036291..pull/574898/head))
Merge: [`ea8c178d2385ec8c1bdb05e29512a6d869127322`](https://github.com/NixOS/nixpkgs/commit/ea8c178d2385ec8c1bdb05e29512a6d869127322)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39369098544/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5z0kn9a1kdvki464068ifj7crzi1zqbw-libsignal-ffi-0.105.0 \
  /nix/store/3l7n3z0ax38mm19ndpr5ghlwgv5azlv0-mautrix-signal-26.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gm2mb1dd73b4dijg0mgv4nphc8m3gh22-libsignal-ffi-0.105.0 \
  /nix/store/170x7bfvn42vii9c9fkk02cwp2n2r7mx-mautrix-signal-26.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i253wr5wj7q91dq88yg3wnnpx97bm3gi-mautrix-signal-26.10 \
  /nix/store/16j2v4hydcwnkls6qq3jyid98mm2hsfi-libsignal-ffi-0.105.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- libsignal-ffi
- mautrix-signal

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- libsignal-ffi
- mautrix-signal

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- libsignal-ffi
- mautrix-signal
