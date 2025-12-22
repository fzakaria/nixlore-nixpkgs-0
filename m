From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vicinae: 0.16.14 -> 0.17.1
Date: Mon, 22 Dec 2025 21:58:45 +0000
Message-ID: <472837.c3684311744@nixpkgs.nixlore.dev>
In-Reply-To: <472837@nixpkgs.nixlore.dev>
References: <472837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472837#issuecomment-3684311744
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 472837`
Commit: [`a6a97ece4af2d395bbee0da4507c8828292e1198`](https://github.com/NixOS/nixpkgs/commit/a6a97ece4af2d395bbee0da4507c8828292e1198) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a6a97ece4af2d395bbee0da4507c8828292e1198..pull/472837/head))
Merge: [`87be785db7a8d94ddc53b9df096996d2e5d83f77`](https://github.com/NixOS/nixpkgs/commit/87be785db7a8d94ddc53b9df096996d2e5d83f77)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20444787093

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472837-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kv3p0z8kdczrdw73lzi53nszmvz0rh2j-nixpkgs-manual \
  /nix/store/ndvw5dh0fdf324cmac4dw62sgngff5vk-vicinae-0.17.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472837-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/m5lf24jpy73a31v5aq14vdk63di006m3-nixpkgs-manual \
  /nix/store/dfy9gympnnn3g8w6pz1gkafdd6c1qw3h-vicinae-0.17.1
```
---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- vicinae

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- vicinae
