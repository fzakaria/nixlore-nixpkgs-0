From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jj-pre-push: UX improvements
Date: Sat, 07 Feb 2026 17:36:33 +0000
Message-ID: <485151.c3864915502@nixpkgs.nixlore.dev>
In-Reply-To: <485151@nixpkgs.nixlore.dev>
References: <485151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485151#issuecomment-3864915502
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485151`
Commit: [`79730099ef07b92c71d03372dddcd7cbbee3383d`](https://github.com/NixOS/nixpkgs/commit/79730099ef07b92c71d03372dddcd7cbbee3383d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/79730099ef07b92c71d03372dddcd7cbbee3383d..pull/485151/head))
Merge: [`eed38cec46632115edf0aa6e5812313307eec8a2`](https://github.com/NixOS/nixpkgs/commit/eed38cec46632115edf0aa6e5812313307eec8a2)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21784025787

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-485151-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/82hy6jvkg0fxxa8j7i1qllkhpz9nxc7l-jj-pre-push-0.3.3 \
  /nix/store/vfm9arsh84gmx6pn5jkpjdg88s62qn3a-jj-pre-push-0.3.3-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-485151-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dmc71lyh1dmp1bc5y9pp5cawizzmgx00-jj-pre-push-0.3.3 \
  /nix/store/z9hrwz1k57wj6syvxx37rj62qxfda18m-jj-pre-push-0.3.3-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-485151-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vv3hg0g7lgx7g02cj7x7zajnq3m3wwi3-jj-pre-push-0.3.3 \
  /nix/store/5lnkhkyi9njxg1idc1mcjdrqzxlhy1wh-jj-pre-push-0.3.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-485151-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/39f1c896cdxr70jckd4jdyp8dzag7009-jj-pre-push-0.3.3 \
  /nix/store/al4vf55kj8b11q4d46qddylmirg9g2cq-jj-pre-push-0.3.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- jj-pre-push
- jj-pre-push.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- jj-pre-push
- jj-pre-push.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- jj-pre-push
- jj-pre-push.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- jj-pre-push
- jj-pre-push.dist
