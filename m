From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidStudioPackages.beta: 2026.2.1.7 -> 2026.2.2.7
Date: Fri, 30 Oct 2026 09:34:02 +0000
Message-ID: <579498.c6519577975@nixpkgs.nixlore.dev>
In-Reply-To: <579498@nixpkgs.nixlore.dev>
References: <579498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579498#issuecomment-6519577975
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579498`
Commit: [`3d43bf7790f9a89bd283e2eeeebb6f9bb5976f32`](https://github.com/NixOS/nixpkgs/commit/3d43bf7790f9a89bd283e2eeeebb6f9bb5976f32) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3d43bf7790f9a89bd283e2eeeebb6f9bb5976f32..pull/579498/head))
Merge: [`0379bfc9893679739ccf3445a4717e51d548c4f4`](https://github.com/NixOS/nixpkgs/commit/0379bfc9893679739ccf3445a4717e51d548c4f4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41032026025/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k3sn1mcqgadfxnahxmj742kc3y2c8wgq-android-studio-beta-2026.2.2.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- androidStudioPackages.beta

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- androidStudioPackages.beta
