From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxv: enable darwin local networking for tests
Date: Tue, 06 Jan 2026 05:38:47 +0000
Message-ID: <477355.c3713185900@nixpkgs.nixlore.dev>
In-Reply-To: <477355@nixpkgs.nixlore.dev>
References: <477355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477355#issuecomment-3713185900
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477355`
Commit: [`9d16ea0c10d8f25f22523ed38a85e8dfdc84df23`](https://github.com/NixOS/nixpkgs/commit/9d16ea0c10d8f25f22523ed38a85e8dfdc84df23) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9d16ea0c10d8f25f22523ed38a85e8dfdc84df23..pull/477355/head))
Merge: [`072da10cc63a84ba864333335fcbb3162e410057`](https://github.com/NixOS/nixpkgs/commit/072da10cc63a84ba864333335fcbb3162e410057)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/20738642822

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-477355-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y8c3wmhwf9d9xzl01vgsvybxmgjry68a-nxv-0.1.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-477355-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vzscycx0s0l8nwji27rl600qchahdydf-nxv-0.1.3
```
---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nxv

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nxv
