From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] az-pim-cli: 1.16.0 -> 1.18.0
Date: Thu, 22 Oct 2026 06:22:25 +0000
Message-ID: <572068.c6334236918@nixpkgs.nixlore.dev>
In-Reply-To: <572068@nixpkgs.nixlore.dev>
References: <572068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572068#issuecomment-6334236918
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572068`
Commit: [`31d40e722ed68f1abe2ae87f00a5b94f18607887`](https://github.com/NixOS/nixpkgs/commit/31d40e722ed68f1abe2ae87f00a5b94f18607887) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/31d40e722ed68f1abe2ae87f00a5b94f18607887..pull/572068/head))
Merge: [`4ee54261a85b70f7c7d43b33c90875f1f9e525f6`](https://github.com/NixOS/nixpkgs/commit/4ee54261a85b70f7c7d43b33c90875f1f9e525f6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39490670310/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5dbxcfhg5h6gazj9yci75v08rgv9qhk9-az-pim-cli-1.17.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mqwr77rg27ylwjl09gfp6gkz566sx7ky-az-pim-cli-1.17.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qp50an7fm403q7kqyim073skg54h7b2y-az-pim-cli-1.17.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- az-pim-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- az-pim-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- az-pim-cli
