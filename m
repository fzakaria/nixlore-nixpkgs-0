From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taoup: 1.1.23 -> 1.21
Date: Sat, 24 Oct 2026 04:18:35 +0000
Message-ID: <524312.c6379768516@nixpkgs.nixlore.dev>
In-Reply-To: <524312@nixpkgs.nixlore.dev>
References: <524312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524312#issuecomment-6379768516
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 524312 --eval local`
Commit: [`1ebbe1513100ce4229e63cecf213b17c0b5db2f9`](https://github.com/NixOS/nixpkgs/commit/1ebbe1513100ce4229e63cecf213b17c0b5db2f9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1ebbe1513100ce4229e63cecf213b17c0b5db2f9..pull/524312/head))
Merge: [`88cda19d9d58fe288d26f4c69a54f8094f3b6aeb`](https://github.com/NixOS/nixpkgs/commit/88cda19d9d58fe288d26f4c69a54f8094f3b6aeb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40060788596/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/caqr5iif9hwcbngy7pq17g3m28kmi657-taoup-1.21
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p5gms2wlwnqiwzswglfslalwgdyzskkk-taoup-1.21
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/77rjji0ny1mvl5fw1620b0xch25x7iak-taoup-1.21
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- taoup

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- taoup

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- taoup
