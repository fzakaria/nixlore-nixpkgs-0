From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flarum: run composer update
Date: Tue, 09 Dec 2025 02:21:09 +0000
Message-ID: <468603.c3629913947@nixpkgs.nixlore.dev>
In-Reply-To: <468603@nixpkgs.nixlore.dev>
References: <468603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468603#issuecomment-3629913947
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468603`
Commit: [`16def8bf9b75d6c63ad926d5cb2a29027caa4a2b`](https://github.com/NixOS/nixpkgs/commit/16def8bf9b75d6c63ad926d5cb2a29027caa4a2b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/16def8bf9b75d6c63ad926d5cb2a29027caa4a2b..pull/468603/head))
Merge: [`eba18d78152de59ba751ab1bc69ebebc430cd70e`](https://github.com/NixOS/nixpkgs/commit/eba18d78152de59ba751ab1bc69ebebc430cd70e)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20049532496

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468603-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/h82430n6r03rr8waf4m7lfzlqk7wfmhv-flarum-1.8.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468603-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4g6waa6p112cbni2lmhhqi6i0clgcl4l-flarum-1.8.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468603-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vmwzhlqyzvna7slij51hxclzvlrrxagf-flarum-1.8.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468603-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1sivf5mx20kd2nnskxvw00irwwyrkcf1-flarum-1.8.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- flarum

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- flarum

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- flarum

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- flarum
