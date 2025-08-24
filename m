From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-native-ci: init at 0.11.1
Date: Sun, 24 Aug 2025 23:20:32 +0000
Message-ID: <436600.c3218445428@nixpkgs.nixlore.dev>
In-Reply-To: <436600@nixpkgs.nixlore.dev>
References: <436600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436600#issuecomment-3218445428
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 436600`
Commit: [`432f0cf748ef605a7d52adfea5be422c69e08949`](https://github.com/NixOS/nixpkgs/commit/432f0cf748ef605a7d52adfea5be422c69e08949) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/432f0cf748ef605a7d52adfea5be422c69e08949..pull/436600/head))
Merge: [`8c721f1b9b45d65ca1da55aae4c54881f0ccad42`](https://github.com/NixOS/nixpkgs/commit/8c721f1b9b45d65ca1da55aae4c54881f0ccad42)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17194847048

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-436600-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/cpkh3fcwyn5n27w3kfignwwlq56c18dy-radicle-native-ci-0.11.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-436600-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/s2lrjcsibfm213iqliqd3j83draypkyc-radicle-native-ci-0.11.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-436600-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rp2bgg0hjzhdd3fgqc2qp2xq6vvn3ipx-radicle-native-ci-0.11.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- radicle-native-ci

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- radicle-native-ci

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- radicle-native-ci

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- radicle-native-ci
