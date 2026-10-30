From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-arch-lint: 1.19.0 -> 1.19.1
Date: Fri, 30 Oct 2026 05:10:50 +0000
Message-ID: <580763.c6515506028@nixpkgs.nixlore.dev>
In-Reply-To: <580763@nixpkgs.nixlore.dev>
References: <580763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580763#issuecomment-6515506028
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580763`
Commit: [`583fc66dfa69ecd052ebacb61b311ca1eabbbb99`](https://github.com/NixOS/nixpkgs/commit/583fc66dfa69ecd052ebacb61b311ca1eabbbb99) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/583fc66dfa69ecd052ebacb61b311ca1eabbbb99..pull/580763/head))
Merge: [`c33df44d4acebeb7438dac9e2498941a8a6395c9`](https://github.com/NixOS/nixpkgs/commit/c33df44d4acebeb7438dac9e2498941a8a6395c9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41006580711/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c62im9qx46w070jnhca7hvps8pslbl42-go-arch-lint-1.19.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2qq1rpsq6s7dqn0d9il65fgwskhgpcsn-go-arch-lint-1.19.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wsrzrf3bnpa822416lplzryhvslhdqqa-go-arch-lint-1.19.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- go-arch-lint

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- go-arch-lint

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- go-arch-lint
