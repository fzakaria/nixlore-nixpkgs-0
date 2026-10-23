From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testkube: 2.12.2 -> 2.14.0
Date: Fri, 23 Oct 2026 04:23:56 +0000
Message-ID: <557954.c6357335038@nixpkgs.nixlore.dev>
In-Reply-To: <557954@nixpkgs.nixlore.dev>
References: <557954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557954#issuecomment-6357335038
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557954`
Commit: [`7316246d05047805aa25425779b81a78ca53051b`](https://github.com/NixOS/nixpkgs/commit/7316246d05047805aa25425779b81a78ca53051b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7316246d05047805aa25425779b81a78ca53051b..pull/557954/head))
Merge: [`2988206a20165a2aae0060ab5e5f3571ada087ab`](https://github.com/NixOS/nixpkgs/commit/2988206a20165a2aae0060ab5e5f3571ada087ab)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39899349316/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/grad3rs28x5iccj383gdfmyrlj045k77-testkube-2.14.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5z7r5zzhyxp5wmmg3m7gzhq3qcnlz7yq-testkube-2.14.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bzpak29r036wcx2v05ah5g1kcgz6n0j9-testkube-2.14.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- testkube

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- testkube

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- testkube
