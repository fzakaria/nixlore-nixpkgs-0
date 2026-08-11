From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spec-kit: 0.0.90 -> 0.16.1
Date: Tue, 11 Aug 2026 08:55:52 +0000
Message-ID: <550706.c5251058755@nixpkgs.nixlore.dev>
In-Reply-To: <550706@nixpkgs.nixlore.dev>
References: <550706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550706#issuecomment-5251058755
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550706`
Commit: [`9b16b224f618072ec868b41ce45c007bfbdd7fc7`](https://github.com/NixOS/nixpkgs/commit/9b16b224f618072ec868b41ce45c007bfbdd7fc7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9b16b224f618072ec868b41ce45c007bfbdd7fc7..pull/550706/head))
Merge: [`d2f302e0d0fc351651bc19e7ef502df3e5db8c6f`](https://github.com/NixOS/nixpkgs/commit/d2f302e0d0fc351651bc19e7ef502df3e5db8c6f)

Logs: https://github.com/bachp/nixpkgs-review-gha/actions/runs/31475073429/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/wk3550d8w5221wjgl19k22hcp3j8dcb6-spec-kit-0.16.1-dist \
  /nix/store/d0l6ax91fb69spmyzx0lfmdf89j180gw-spec-kit-0.16.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/gbvrrf4bgpn94xwd3ahvl6x4abjxzzi1-spec-kit-0.16.1-dist \
  /nix/store/79q362apazp23kaii6728ymbfadmxlvj-spec-kit-0.16.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/bry3bjh7kgf423arcnw4m37k0g3406i5-spec-kit-0.16.1-dist \
  /nix/store/rvliphl49yly6w9d0cmdvipyk7i3vydg-spec-kit-0.16.1
```
---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :white_check_mark: 1 package built:

- spec-kit

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :white_check_mark: 1 package built:

- spec-kit

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :white_check_mark: 1 package built:

- spec-kit
