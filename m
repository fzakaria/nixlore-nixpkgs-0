From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.qodeassist-plugin: 0.9.4 -> 0.9.7
Date: Mon, 22 Dec 2025 21:58:43 +0000
Message-ID: <472365.c3684311647@nixpkgs.nixlore.dev>
In-Reply-To: <472365@nixpkgs.nixlore.dev>
References: <472365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472365#issuecomment-3684311647
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 472365  -a kdePackages.qodeassist-plugin.passthru.tests.test-version`
Commit: [`96e34d472ef241e720faaf85861768c4b261e24a`](https://github.com/NixOS/nixpkgs/commit/96e34d472ef241e720faaf85861768c4b261e24a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/96e34d472ef241e720faaf85861768c4b261e24a..pull/472365/head))
Merge: [`f612f2f920f7674b875865dcc18e87c26a7f8660`](https://github.com/NixOS/nixpkgs/commit/f612f2f920f7674b875865dcc18e87c26a7f8660)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20444894795

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472365-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4l82fmkna2pimhik42pfbvmyg7yvd8qn-qodeassist-plugin-0.9.7 \
  /nix/store/mgs4syb4vi9i0bpp63grmdj593a4p858-qodeassist-plugin-test
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472365-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0sdr6y72fymqcplpwkbmrqwm280p9har-qodeassist-plugin-0.9.7 \
  /nix/store/0q2p9cri1rlkcfr8xfcdqyaaimi24jig-qodeassist-plugin-test
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- kdePackages.qodeassist-plugin (qt6Packages.qodeassist-plugin)
- kdePackages.qodeassist-plugin.passthru.tests.test-version

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- kdePackages.qodeassist-plugin (qt6Packages.qodeassist-plugin)
- kdePackages.qodeassist-plugin.passthru.tests.test-version
