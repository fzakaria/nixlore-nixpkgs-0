From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth-zoo: 2026.11.2 -> 2026.11.4
Date: Sat, 14 Nov 2026 22:37:34 +0000
Message-ID: <588297.c6885296616@nixpkgs.nixlore.dev>
In-Reply-To: <588297@nixpkgs.nixlore.dev>
References: <588297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588297#issuecomment-6885296616
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588297`
Commit: [`0c97fd31a8303ac743d569a32ccef9a072cf7f8d`](https://github.com/NixOS/nixpkgs/commit/0c97fd31a8303ac743d569a32ccef9a072cf7f8d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0c97fd31a8303ac743d569a32ccef9a072cf7f8d..pull/588297/head))
Merge: [`43587cc632db61b65b76d564a79bc4a149c5f79e`](https://github.com/NixOS/nixpkgs/commit/43587cc632db61b65b76d564a79bc4a149c5f79e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43648471295/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kb4aph7j013yiv9486d9sccgflbl0r2h-python3.13-unsloth-zoo-2026.11.4 \
  /nix/store/n6lj9szqj7zkffzpcvrmkfmaycaszyc0-python3.14-unsloth-zoo-2026.11.4-dist \
  /nix/store/p4mfh43n8429gypmgfw62325nzlqkhpc-python3.14-unsloth-zoo-2026.11.4 \
  /nix/store/v24gzkwbvrbgn55vdf4vy869d184b7rx-python3.13-unsloth-zoo-2026.11.4-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.unsloth
- python314Packages.unsloth

  :white_check_mark: 2 packages built:

- python313Packages.unsloth-zoo
- python314Packages.unsloth-zoo
