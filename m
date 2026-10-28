From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alacritty{,-graphics}: migrate override to by-name, use strictDeps and structuredAttrs, fix failing darwin test
Date: Wed, 28 Oct 2026 22:53:05 +0000
Message-ID: <580264.c6482776483@nixpkgs.nixlore.dev>
In-Reply-To: <580264@nixpkgs.nixlore.dev>
References: <580264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580264#issuecomment-6482776483
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 580264`
Commit: [`6e269a2e32e8343767545f0267f75838531968ef`](https://github.com/NixOS/nixpkgs/commit/6e269a2e32e8343767545f0267f75838531968ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6e269a2e32e8343767545f0267f75838531968ef..pull/580264/head))
Merge: [`c04715722e875733baf39f60367434ef75628e51`](https://github.com/NixOS/nixpkgs/commit/c04715722e875733baf39f60367434ef75628e51)

Logs: https://github.com/guylamar2006/nixpkgs-review-gha/actions/runs/40781871822/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- alacritty-graphics
- alacritty
- wio

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- alacritty
- alacritty-graphics
- wio

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- alacritty
- alacritty-graphics
