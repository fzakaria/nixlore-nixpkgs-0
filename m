From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-toolbelt: 1.11.0 -> 1.12.0
Date: Fri, 23 Oct 2026 00:18:48 +0000
Message-ID: <561285.c6354280578@nixpkgs.nixlore.dev>
In-Reply-To: <561285@nixpkgs.nixlore.dev>
References: <561285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561285#issuecomment-6354280578
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561285`
Commit: [`96298f01fff2e8d8af623038cb8f0ec7311ca35f`](https://github.com/NixOS/nixpkgs/commit/96298f01fff2e8d8af623038cb8f0ec7311ca35f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/96298f01fff2e8d8af623038cb8f0ec7311ca35f..pull/561285/head))
Merge: [`f8c40d7a154caa3ebc8a685dfd2b38435ef56bc0`](https://github.com/NixOS/nixpkgs/commit/f8c40d7a154caa3ebc8a685dfd2b38435ef56bc0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39875907185/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4nm9f1c8js1fkwl6zw2pl9bgxrwfb6w2-git-toolbelt-1.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nqyqpwa26lwacgdn12r2z91gcx4rkh60-git-toolbelt-1.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/909qnza6cj2i9cciy2sirpkp35dk9hxr-git-toolbelt-1.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- git-toolbelt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- git-toolbelt

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- git-toolbelt
