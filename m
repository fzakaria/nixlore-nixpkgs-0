From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icinga2-agent: 2.16.3 -> 2.16.6
Date: Fri, 06 Nov 2026 01:29:11 +0000
Message-ID: <583376.c6674237379@nixpkgs.nixlore.dev>
In-Reply-To: <583376@nixpkgs.nixlore.dev>
References: <583376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583376#issuecomment-6674237379
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583376`
Commit: [`47150e266609591f9bf23c5d15572b5e2be3aca2`](https://github.com/NixOS/nixpkgs/commit/47150e266609591f9bf23c5d15572b5e2be3aca2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/47150e266609591f9bf23c5d15572b5e2be3aca2..pull/583376/head))
Merge: [`a97ab2a222d8f28be99daa65643affeb523aba82`](https://github.com/NixOS/nixpkgs/commit/a97ab2a222d8f28be99daa65643affeb523aba82)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42142910593/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ciykv2l0z325bk5k68yla03mhkksa470-icinga2-agent-2.16.6 \
  /nix/store/ngb85hqnvlssafss50px3jncmkpa2j2i-icinga2-agent-2.16.6-doc
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cmnri8lh334p4jskwz6a9zmfzhdpj0f5-icinga2-agent-2.16.6 \
  /nix/store/nzcr127m5n5maas6b6cjx007nxvwpbvh-icinga2-agent-2.16.6-doc
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- icinga2

  :white_check_mark: 1 package built:

- icinga2-agent

---
### `aarch64-linux`

  :x: 1 package failed to build:

- icinga2

  :white_check_mark: 1 package built:

- icinga2-agent
