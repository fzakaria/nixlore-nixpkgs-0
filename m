From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] google-chrome: 147.0.7727.101 -> 147.0.7727.116
Date: Wed, 22 Apr 2026 21:27:37 +0000
Message-ID: <512532.c4300076239@nixpkgs.nixlore.dev>
In-Reply-To: <512532@nixpkgs.nixlore.dev>
References: <512532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512532#issuecomment-4300076239
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512532`
Commit: [`209b0b89f090904102480b81506f7af7bdab5779`](https://github.com/NixOS/nixpkgs/commit/209b0b89f090904102480b81506f7af7bdab5779) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/209b0b89f090904102480b81506f7af7bdab5779..pull/512532/head))
Merge: [`8fe7ff19f0b053ee601ad89ffa43e44d37c0dd49`](https://github.com/NixOS/nixpkgs/commit/8fe7ff19f0b053ee601ad89ffa43e44d37c0dd49)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24803325827

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512532-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/cz9iv9y7k3m7di6znlv0zs8nfzjh0qsm-google-chrome-147.0.7727.116 \
  /nix/store/mzqj6vhnwzf599ca2inxmz4l6ska0wx1-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512532-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fg76x21l3vcmkkqrnyz8i8k6jxq3vbfp-google-chrome-147.0.7727.117 \
  /nix/store/60qjhw9fanflsj3mkg3chdryv7ci35gb-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512532-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6j7nl3k8p39yh0yar9id473qzidcvawq-google-chrome-147.0.7727.117 \
  /nix/store/6ac27qpc0czazmizwdk2vajlsl3gvhlj-netflix-via-google-chrome
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix
