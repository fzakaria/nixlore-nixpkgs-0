From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faas-cli: 0.18.12 -> 0.18.18
Date: Fri, 23 Oct 2026 01:31:10 +0000
Message-ID: <560053.c6355213821@nixpkgs.nixlore.dev>
In-Reply-To: <560053@nixpkgs.nixlore.dev>
References: <560053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560053#issuecomment-6355213821
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 560053`
Commit: [`6c5c79f30635bf8f3207e322d3e98a3bf3999c26`](https://github.com/NixOS/nixpkgs/commit/6c5c79f30635bf8f3207e322d3e98a3bf3999c26) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c5c79f30635bf8f3207e322d3e98a3bf3999c26..pull/560053/head))
Merge: [`31bc2f93bd461b9cafc8712c86645d3628365178`](https://github.com/NixOS/nixpkgs/commit/31bc2f93bd461b9cafc8712c86645d3628365178)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39884009132/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wwz3csczszv2xbzrfmch8kfhxyca50lp-faas-cli-0.18.16
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3waj5bapl11crxpcq80ab5zqpfv0fakb-faas-cli-0.18.16
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4lhgsxh40pr18kfpkhbj99wmwnpaafgf-faas-cli-0.18.16
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- faas-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- faas-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- faas-cli
