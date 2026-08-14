From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulu26: init at 26.32.13
Date: Fri, 14 Aug 2026 12:10:46 +0000
Message-ID: <548123.c5293130913@nixpkgs.nixlore.dev>
In-Reply-To: <548123@nixpkgs.nixlore.dev>
References: <548123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548123#issuecomment-5293130913
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 548123`
Commit: [`32f383b4be6b29f82e27dc01937792fd86e86319`](https://github.com/NixOS/nixpkgs/commit/32f383b4be6b29f82e27dc01937792fd86e86319) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/32f383b4be6b29f82e27dc01937792fd86e86319..pull/548123/head))
Merge: [`34822ded609c8bfcfe81dfa73058465f6901c561`](https://github.com/NixOS/nixpkgs/commit/34822ded609c8bfcfe81dfa73058465f6901c561)

Logs: https://github.com/bachp/nixpkgs-review-gha/actions/runs/31798966250/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/pg3126bd7ps480pwjj8inblfgzpilp84-zulu-ca-jdk-26.0.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/aixysmgv7cxrji3rppkk2cb7p8appha5-zulu-ca-jdk-26.0.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/ypxya3kqz3nxjrwrx5601knbq9v42r1i-zulu-ca-jdk-26.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zulu26

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zulu26

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- zulu26
