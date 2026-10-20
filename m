From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crengine-ng: 0.9.13 -> 0.9.15
Date: Tue, 20 Oct 2026 16:51:12 +0000
Message-ID: <572476.c6296264884@nixpkgs.nixlore.dev>
In-Reply-To: <572476@nixpkgs.nixlore.dev>
References: <572476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572476#issuecomment-6296264884
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572476`
Commit: [`67e74b986333b23e4b4b659137073eab12b8af45`](https://github.com/NixOS/nixpkgs/commit/67e74b986333b23e4b4b659137073eab12b8af45) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67e74b986333b23e4b4b659137073eab12b8af45..pull/572476/head))
Merge: [`de49147860840a0c5328b0f9f94b07f34b0e9ce9`](https://github.com/NixOS/nixpkgs/commit/de49147860840a0c5328b0f9f94b07f34b0e9ce9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39460005192/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sjh36rzf1l2fnwaix17931z8msd4vaf5-crengine-ng-0.9.14
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dxdysv0nmiq9qzf22f6g97padd5va9sv-crengine-ng-0.9.14
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jkiz7v5wwff0y2cln0f0y9lxhpbhggfz-crengine-ng-0.9.14
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- crengine-ng

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- crengine-ng

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- crengine-ng
