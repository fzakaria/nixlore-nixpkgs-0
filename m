From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sos: 4.11.2 -> 4.12.1
Date: Wed, 11 Nov 2026 11:33:33 +0000
Message-ID: <584834.c6794699233@nixpkgs.nixlore.dev>
In-Reply-To: <584834@nixpkgs.nixlore.dev>
References: <584834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584834#issuecomment-6794699233
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584834`
Commit: [`6adc1be2779f4a6b92c8457c8ff5814f42add7c7`](https://github.com/NixOS/nixpkgs/commit/6adc1be2779f4a6b92c8457c8ff5814f42add7c7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6adc1be2779f4a6b92c8457c8ff5814f42add7c7..pull/584834/head))
Merge: [`416bd8b4114c3ef6117d531d82c959ab7534f0cc`](https://github.com/NixOS/nixpkgs/commit/416bd8b4114c3ef6117d531d82c959ab7534f0cc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43012626191/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4sm30vzdji5kwgsxcxd1lxh0g9izr6j7-python3.14-sos-4.12.1 \
  /nix/store/p13lyls1ncxambgmppr5j686a9fklbfj-python3.14-sos-4.12.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lhd7mlmfx7marrl14vrv05p06p6ppyi7-python3.14-sos-4.12.1-dist \
  /nix/store/159v6dq7n1snq72ya5f9vczbib5f20yx-python3.14-sos-4.12.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sos

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sos
