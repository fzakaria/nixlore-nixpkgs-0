From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus-spawn: 0.2.15 -> 0.3.12
Date: Tue, 20 Oct 2026 08:09:13 +0000
Message-ID: <574091.c6286474263@nixpkgs.nixlore.dev>
In-Reply-To: <574091@nixpkgs.nixlore.dev>
References: <574091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574091#issuecomment-6286474263
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574091`
Commit: [`fe6a76611409f6a2a8f5b669c38f27b663f91dae`](https://github.com/NixOS/nixpkgs/commit/fe6a76611409f6a2a8f5b669c38f27b663f91dae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fe6a76611409f6a2a8f5b669c38f27b663f91dae..pull/574091/head))
Merge: [`a8be48ff22c68ad752091fa5f6c0468c895eb9a7`](https://github.com/NixOS/nixpkgs/commit/a8be48ff22c68ad752091fa5f6c0468c895eb9a7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39387129878/attempts/1

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ryvlwds9zjdz7nj5nzm3f2s8hjypqfdh-incus-spawn-0.3.12
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ypb00q3fg2p0p5262w0a41nr1kbzrpks-incus-spawn-0.3.12
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- incus-spawn

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- incus-spawn

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- incus-spawn
