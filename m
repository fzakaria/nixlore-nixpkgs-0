From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepseek-harness: 0.2.0-rc.2 -> 0.2.1-alpha.2
Date: Tue, 13 Oct 2026 13:39:37 +0000
Message-ID: <573598.c6146865749@nixpkgs.nixlore.dev>
In-Reply-To: <573598@nixpkgs.nixlore.dev>
References: <573598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573598#issuecomment-6146865749
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 573598`
Commit: [`99aef76635030cd96e44c1c5709547db96eab815`](https://github.com/NixOS/nixpkgs/commit/99aef76635030cd96e44c1c5709547db96eab815) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/99aef76635030cd96e44c1c5709547db96eab815..pull/573598/head))
Merge: [`6f9bdab9330a2a4d468b2465882b7431b439a49a`](https://github.com/NixOS/nixpkgs/commit/6f9bdab9330a2a4d468b2465882b7431b439a49a)

Triggered by @tlvince (323761)
Logs: https://github.com/tlvince/nixpkgs-review-gha/actions/runs/38404536904/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tlvince-nixos-config.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tlvince-nixos-config.cachix.org-1:PYVWI+uNlq7mSJxFSPDkkCEtaeQeF4WvjtQKa53ZOyM=
  ' \
  /nix/store/j1hpvzs9gkd6lz3k2xwb7434c1b3qnb1-deepseek-harness-0.2.1-alpha.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tlvince-nixos-config.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tlvince-nixos-config.cachix.org-1:PYVWI+uNlq7mSJxFSPDkkCEtaeQeF4WvjtQKa53ZOyM=
  ' \
  /nix/store/fni7q3x4grhl2ilzlmyid4330rm4imqv-deepseek-harness-0.2.1-alpha.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- deepseek-harness

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- deepseek-harness
