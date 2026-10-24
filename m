From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wait4x: 3.7.2 -> 3.7.3
Date: Sat, 24 Oct 2026 23:33:02 +0000
Message-ID: <578114.c6390920792@nixpkgs.nixlore.dev>
In-Reply-To: <578114@nixpkgs.nixlore.dev>
References: <578114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578114#issuecomment-6390920792
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578114`
Commit: [`963fbccfac6564dcfe82ea8afd50c764563cb57f`](https://github.com/NixOS/nixpkgs/commit/963fbccfac6564dcfe82ea8afd50c764563cb57f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/963fbccfac6564dcfe82ea8afd50c764563cb57f..pull/578114/head))
Merge: [`f900a2e1aa4b6aaa96fe78cfe13f421a17ddd67f`](https://github.com/NixOS/nixpkgs/commit/f900a2e1aa4b6aaa96fe78cfe13f421a17ddd67f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40142492063/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2x7s9jn0rwi56xqv9wf0378v2riz1zg6-wait4x-3.7.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8kf39k4bw1lnc91z310g70g5h6b4437s-wait4x-3.7.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j9bg63n256a23jlwdxc7v0j0rnhwgdj9-wait4x-3.7.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wait4x

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wait4x

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- wait4x
