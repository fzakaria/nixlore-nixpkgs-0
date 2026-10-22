From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mrbayes: 3.2.7a -> 3.2.10
Date: Thu, 22 Oct 2026 13:06:45 +0000
Message-ID: <564597.c6341505104@nixpkgs.nixlore.dev>
In-Reply-To: <564597@nixpkgs.nixlore.dev>
References: <564597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564597#issuecomment-6341505104
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 564597`
Commit: [`7273fca06426b8a65d7a123e370451208aa78286`](https://github.com/NixOS/nixpkgs/commit/7273fca06426b8a65d7a123e370451208aa78286) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7273fca06426b8a65d7a123e370451208aa78286..pull/564597/head))
Merge: [`14c4e3a86e08d942783d95ebf4f887e478b58916`](https://github.com/NixOS/nixpkgs/commit/14c4e3a86e08d942783d95ebf4f887e478b58916)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39776274453/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z1z0f1f9j220ywchvfs832z275hprk9g-mrbayes-3.2.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xq5wzmwl4scx76r5j01k4w55jbg7ydfx-mrbayes-3.2.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mrbayes

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mrbayes

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
