From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firecracker: 1.16.1 -> 1.17.0
Date: Fri, 23 Oct 2026 01:46:34 +0000
Message-ID: <559895.c6355405276@nixpkgs.nixlore.dev>
In-Reply-To: <559895@nixpkgs.nixlore.dev>
References: <559895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559895#issuecomment-6355405276
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559895`
Commit: [`056bf05bac23ca1a6599e20c79c958c58d721aee`](https://github.com/NixOS/nixpkgs/commit/056bf05bac23ca1a6599e20c79c958c58d721aee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/056bf05bac23ca1a6599e20c79c958c58d721aee..pull/559895/head))
Merge: [`acedcd3271ac4b25672faad26cef46005b1257e6`](https://github.com/NixOS/nixpkgs/commit/acedcd3271ac4b25672faad26cef46005b1257e6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39884908412/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hnqmgzg00pnrsz4jz0fr0gvjzpinr9y7-flintlock-0.15.2 \
  /nix/store/ip873g44gmq8456bgpwphp9hh0zvkn2v-firecracker-1.17.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z904jlkhpkv5kl15jnj3ghq5gdpsqj0c-flintlock-0.15.2 \
  /nix/store/9w8qm9azqykzicsvzw2gbvhfrz4dbvig-firecracker-1.17.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- firecracker
- flintlock

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- firecracker
- flintlock

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
