From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxvg: 0.0.6 -> 0.0.7
Date: Wed, 19 Aug 2026 20:03:23 +0000
Message-ID: <553505.c5347346966@nixpkgs.nixlore.dev>
In-Reply-To: <553505@nixpkgs.nixlore.dev>
References: <553505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553505#issuecomment-5347346966
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Commands:

- `nixpkgs-review --package oxvg` on `aarch64-darwin`
- `nixpkgs-review pr 553505 --package oxvg` on `aarch64-linux`

Commit: `d6ab1aff3c589522b1d87af2dda30eb4b4ee1695`

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- oxvg

### `aarch64-linux`

  :white_check_mark: 1 package built:

- oxvg

Additional smoke tests passed in both review shells:

- `oxvg --version` returned `oxvg 0.0.7`.
- `oxvg optimise` accepted sample SVG on stdin and emitted optimized SVG.
- `oxvg jsx` accepted sample SVG on stdin and emitted a React component containing SVG.
