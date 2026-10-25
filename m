From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcfflasher: 4.12.1 -> 4.12.2
Date: Sun, 25 Oct 2026 01:04:19 +0000
Message-ID: <576439.c6391731109@nixpkgs.nixlore.dev>
In-Reply-To: <576439@nixpkgs.nixlore.dev>
References: <576439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576439#issuecomment-6391731109
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576439`
Commit: [`84e1cc6969d4f3240d520209e51c08b604eba67f`](https://github.com/NixOS/nixpkgs/commit/84e1cc6969d4f3240d520209e51c08b604eba67f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/84e1cc6969d4f3240d520209e51c08b604eba67f..pull/576439/head))
Merge: [`a94144d301fc27586a7a68e5ea6f4513daf2e8e1`](https://github.com/NixOS/nixpkgs/commit/a94144d301fc27586a7a68e5ea6f4513daf2e8e1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40148243261/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sl14scgx9jni92nlqg1zqc37k1ilwghf-gcfflasher-4.12.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/70k8mfzznccsr43cqyzmxbvicalyxylf-gcfflasher-4.12.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m3i7y9imfsp3gzjdjkk307v2fkkv6hmm-gcfflasher-4.12.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gcfflasher

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gcfflasher

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gcfflasher
