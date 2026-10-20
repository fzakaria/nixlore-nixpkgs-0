From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mhost: 0.11.4 -> 0.12.1
Date: Tue, 20 Oct 2026 23:21:52 +0000
Message-ID: <571955.c6304013853@nixpkgs.nixlore.dev>
In-Reply-To: <571955@nixpkgs.nixlore.dev>
References: <571955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571955#issuecomment-6304013853
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 571955`
Commit: [`0b67fe9dcab7d085cdc36b6c363039c8ee19aea5`](https://github.com/NixOS/nixpkgs/commit/0b67fe9dcab7d085cdc36b6c363039c8ee19aea5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0b67fe9dcab7d085cdc36b6c363039c8ee19aea5..pull/571955/head))
Merge: [`b81614e2ba63c15c673789a9455a0594dbe5df7a`](https://github.com/NixOS/nixpkgs/commit/b81614e2ba63c15c673789a9455a0594dbe5df7a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39512686861/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4sh30lkp594gph3bksqh1qan52qg5r0b-mhost-0.12.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3h37xp17lcfnphbgqacqsyjzw1774hfa-mhost-0.12.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9801lm808cpn6habw3cv6rc0ih6qwkf3-mhost-0.12.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mhost

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mhost

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mhost
