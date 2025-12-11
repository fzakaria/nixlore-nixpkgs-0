From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] zunit: workaround GitHub repo archive directory missing with forceFetchGit instead of deepClone
Date: Thu, 11 Dec 2025 22:23:13 +0000
Message-ID: <468680.c3644041384@nixpkgs.nixlore.dev>
In-Reply-To: <468680@nixpkgs.nixlore.dev>
References: <468680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468680#issuecomment-3644041384
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468680`
Commit: [`acacc4662c9e8c6ab2bc7f5f42886846b1ec1198`](https://github.com/NixOS/nixpkgs/commit/acacc4662c9e8c6ab2bc7f5f42886846b1ec1198) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/acacc4662c9e8c6ab2bc7f5f42886846b1ec1198..pull/468680/head))
Merge: [`901694400e818008a708de83d764fcb9582ac00a`](https://github.com/NixOS/nixpkgs/commit/901694400e818008a708de83d764fcb9582ac00a)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20149178464

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468680-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rm9pnczchz48czz067hf4wq1680ng13j-zunit-0.8.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468680-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1vd9llcp04273z9j3km7lv7a1zsl44p0-zunit-0.8.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468680-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/f3i3qwlhga9910b0chs0939qg3qlpbi9-zunit-0.8.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468680-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3d7lslv2vwcld8f8gg7p2i4i16n7sy8d-zunit-0.8.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zunit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zunit

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zunit

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zunit
