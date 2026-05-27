From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] google-chrome: 148.0.7778.178 -> 148.0.7778.215
Date: Wed, 27 May 2026 22:38:31 +0000
Message-ID: <525032.c4559214906@nixpkgs.nixlore.dev>
In-Reply-To: <525032@nixpkgs.nixlore.dev>
References: <525032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525032#issuecomment-4559214906
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 525032`
Commit: [`287d3dc160f9cab054ddf401dc93c9e193a9f9e5`](https://github.com/NixOS/nixpkgs/commit/287d3dc160f9cab054ddf401dc93c9e193a9f9e5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/287d3dc160f9cab054ddf401dc93c9e193a9f9e5..pull/525032/head))
Merge: [`d7e699a8d497faa4bf96494e8823140c169245dc`](https://github.com/NixOS/nixpkgs/commit/d7e699a8d497faa4bf96494e8823140c169245dc)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/26542683043

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-525032-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/sdxrksd1wvmnpdsv8wb5bnfnr7s5j5q2-google-chrome-148.0.7778.215 \
  /nix/store/8ajznbrvpc59jf68164dhagr5cdxx597-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-525032-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pb8kf7i9mabiznbxbmv8bja9lcprzbff-google-chrome-148.0.7778.216 \
  /nix/store/f6znbh036gizk15myfzccs7pcyhprz02-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-525032-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wgycnf8rdlkghf1fgwzkb0ywxqddq16z-google-chrome-148.0.7778.216 \
  /nix/store/jgw5jlsr2ryskp0g7ssmiay1h09sdq9z-netflix-via-google-chrome
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix
