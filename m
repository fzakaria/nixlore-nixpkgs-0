From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.telethon, mautrix-telethon: fix build
Date: Wed, 18 Mar 2026 21:54:00 +0000
Message-ID: <499456.c4085796253@nixpkgs.nixlore.dev>
In-Reply-To: <499456@nixpkgs.nixlore.dev>
References: <499456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499456#issuecomment-4085796253
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499456`
Commit: [`a73ecb8d7a09c4e188e85b02c8fce703297d36de`](https://github.com/NixOS/nixpkgs/commit/a73ecb8d7a09c4e188e85b02c8fce703297d36de) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a73ecb8d7a09c4e188e85b02c8fce703297d36de..pull/499456/head))
Merge: [`c7537cece66bbd2941fa359045e0788170c76da3`](https://github.com/NixOS/nixpkgs/commit/c7537cece66bbd2941fa359045e0788170c76da3)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23268680026

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499456-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4252m5idrvvamczr01r3zqx0yhmp3mjc-python3.13-telethon-1.42.0 \
  /nix/store/xlkp055cmgi5fywbma805iwqa1jl1f33-python3.13-telethon-1.42.0-dist \
  /nix/store/djnqg1fb3lw6d4zh9fzg3j269icq0kvp-tg-archive-1.3.1 \
  /nix/store/p3zwflhp4x7w0bkab69cfjiccs6carcl-tg-archive-1.3.1-dist \
  /nix/store/cla2ihw3cgg4qjf9i5b2h6svwg32y6z1-tgeraser-1.5.1 \
  /nix/store/ahn5par7j1abfkfxg8w69zza2i9l4z57-tgeraser-1.5.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499456-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fhsypgk7p100w5gr2bx4zzi1ddfhkn1d-python3.13-telethon-1.42.0 \
  /nix/store/qn7gq9fa8imcgbrxjm9jlisfyimhc1cw-python3.13-telethon-1.42.0-dist \
  /nix/store/26wpcay4cnyxd5fdfpi80gssb5gzd7k2-tg-archive-1.3.1 \
  /nix/store/d6v2kmaai2qpxsp1nfxyb7hypazjrsnl-tg-archive-1.3.1-dist \
  /nix/store/0w33qqsfy72p4imh7mn5qxgsi4mh00is-tgeraser-1.5.1 \
  /nix/store/flsyljcm4lvpd457c0f9qi9dmrnm7m6n-tgeraser-1.5.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-499456-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/q3rhzg8c6qi39q6qa3jb6452fjb1jhms-python3.13-telethon-1.42.0 \
  /nix/store/ddyxg9q45sdndrdgxxvf0g6s737d4fm6-python3.13-telethon-1.42.0-dist \
  /nix/store/b4vksx8qv7hhhcjx3xgvkfgy7x6q317i-tg-archive-1.3.1 \
  /nix/store/ywpp27ngijp5pshmd69db26qvjc872fj-tg-archive-1.3.1-dist \
  /nix/store/lbqaqhlzpkxrln968y2zh4a1fpblnl34-tgeraser-1.5.1 \
  /nix/store/84g8mv2wcxi2ksb0j6bk8dnq9frfkwvr-tgeraser-1.5.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-499456-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/i5z0mrmsnyz9s7qh855sab7h32bb66gx-python3.13-telethon-1.42.0 \
  /nix/store/c5jcipxlab78c83xc5ipb9w1idsg1pvx-python3.13-telethon-1.42.0-dist \
  /nix/store/kp4y8khm3rj8wcfd99wpi9j7102clyjv-tg-archive-1.3.1 \
  /nix/store/y7nflr4hgpa4phz134iqb5brcx2xxj9z-tg-archive-1.3.1-dist \
  /nix/store/b3hjbx0jyr54rbsrzb3y569s8ghgyxf7-tgeraser-1.5.1 \
  /nix/store/0g9bynmx4m5lm12h6ihd6cdg0cwj07iq-tgeraser-1.5.1-dist
```
---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- mautrix-telegram
- mautrix-telegram.dist

  :white_check_mark: 6 packages built:

- python313Packages.telethon
- python313Packages.telethon.dist
- tg-archive
- tg-archive.dist
- tgeraser
- tgeraser.dist

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- mautrix-telegram
- mautrix-telegram.dist

  :white_check_mark: 6 packages built:

- python313Packages.telethon
- python313Packages.telethon.dist
- tg-archive
- tg-archive.dist
- tgeraser
- tgeraser.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- python313Packages.telethon
- python313Packages.telethon.dist
- tg-archive
- tg-archive.dist
- tgeraser
- tgeraser.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- python313Packages.telethon
- python313Packages.telethon.dist
- tg-archive
- tg-archive.dist
- tgeraser
- tgeraser.dist
