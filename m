From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yamlscript: 0.3.5 -> 0.3.7
Date: Fri, 30 Oct 2026 06:35:35 +0000
Message-ID: <580373.c6516600950@nixpkgs.nixlore.dev>
In-Reply-To: <580373@nixpkgs.nixlore.dev>
References: <580373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580373#issuecomment-6516600950
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580373`
Commit: [`fe032744d1f69c2e628b13e328e6fad80de66573`](https://github.com/NixOS/nixpkgs/commit/fe032744d1f69c2e628b13e328e6fad80de66573) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fe032744d1f69c2e628b13e328e6fad80de66573..pull/580373/head))
Merge: [`2e3d64c42bfd14c756ca75ceb7a3d470fd95e089`](https://github.com/NixOS/nixpkgs/commit/2e3d64c42bfd14c756ca75ceb7a3d470fd95e089)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41014009235/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k6cmkml4bk0mpwyzmyvm69p477qa2w2x-yamlscript-0.3.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p9r60ajglvhby607423cha4p7hn80c73-yamlscript-0.3.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gwg2zg67pdwhs4932zj5sw96z3dsk1cv-yamlscript-0.3.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yamlscript

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yamlscript

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- yamlscript
