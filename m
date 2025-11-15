From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoneminder: 1.36.35 -> 1.36.36, fix building against FFmpeg 8.0
Date: Sat, 15 Nov 2025 19:13:26 +0000
Message-ID: <448601.c3536792545@nixpkgs.nixlore.dev>
In-Reply-To: <448601@nixpkgs.nixlore.dev>
References: <448601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448601#issuecomment-3536792545
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448601  -a nixosTests.zoneminder`
Commit: [`b78ac89327088dacfc99fdf88631dd2974c50a5b`](https://github.com/NixOS/nixpkgs/commit/b78ac89327088dacfc99fdf88631dd2974c50a5b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b78ac89327088dacfc99fdf88631dd2974c50a5b..pull/448601/head))
Merge: [`0fa73d498abeac03e53095f1abf901023909e3df`](https://github.com/NixOS/nixpkgs/commit/0fa73d498abeac03e53095f1abf901023909e3df)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19394266833

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-448601-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5rhddc9y92jkxvdbrc6qpcx4m5bin01n-vm-test-run-zoneminder \
  /nix/store/afgx90ij2k910d0cjqnznp2mi0c2c1dh-zoneminder-1.36.36
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-448601-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/z40jhfd5vz7zqmyylwqvl8f22kzjpryz-zoneminder-1.36.36
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.zoneminder

  :white_check_mark: 1 package built:

- zoneminder

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nixosTests.zoneminder

  :white_check_mark: 1 package built:

- zoneminder

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
