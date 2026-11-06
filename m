From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regex-tui: 0.7.0 -> 0.8.0
Date: Fri, 06 Nov 2026 00:13:13 +0000
Message-ID: <583803.c6672985625@nixpkgs.nixlore.dev>
In-Reply-To: <583803@nixpkgs.nixlore.dev>
References: <583803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583803#issuecomment-6672985625
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583803`
Commit: [`ff0ecdff757a80807ceac0086b28d57fa03b1218`](https://github.com/NixOS/nixpkgs/commit/ff0ecdff757a80807ceac0086b28d57fa03b1218) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff0ecdff757a80807ceac0086b28d57fa03b1218..pull/583803/head))
Merge: [`9fddb2e5504910dcd6aa2d5b909e8784bb866c73`](https://github.com/NixOS/nixpkgs/commit/9fddb2e5504910dcd6aa2d5b909e8784bb866c73)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42134655355/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jcjphi60yq49qmrz2pq0dvsbjyqybcbf-regex-tui-0.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zsqki9riilfp8z14ipf1is5j2rc0rvwx-regex-tui-0.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/58s4sypwdx39bgxv8szws7phmg26hq2k-regex-tui-0.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- regex-tui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- regex-tui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- regex-tui
