From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfpm: 2.47.0 -> 2.48.0
Date: Thu, 22 Oct 2026 05:19:27 +0000
Message-ID: <573334.c6333365162@nixpkgs.nixlore.dev>
In-Reply-To: <573334@nixpkgs.nixlore.dev>
References: <573334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573334#issuecomment-6333365162
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573334`
Commit: [`b21830b7afe613992d53c584b7f456f48929d5d8`](https://github.com/NixOS/nixpkgs/commit/b21830b7afe613992d53c584b7f456f48929d5d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b21830b7afe613992d53c584b7f456f48929d5d8..pull/573334/head))
Merge: [`522c9609fec3f72a2ed643e817880e9a28155db6`](https://github.com/NixOS/nixpkgs/commit/522c9609fec3f72a2ed643e817880e9a28155db6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39433425613/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5qys9d2piih6fziylp7dqgvjp0mwjjni-nfpm-2.48.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xkhwzylms5p7yx8l0xq6drdq7b4bf7n6-nfpm-2.48.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cg8zljd63pwi43gxdxn4hrxr77pbl1bc-nfpm-2.48.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nfpm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nfpm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nfpm
