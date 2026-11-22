From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] secrethound: 1.3.0 -> 1.3.3
Date: Sun, 22 Nov 2026 09:07:13 +0000
Message-ID: <591569.c7076944502@nixpkgs.nixlore.dev>
In-Reply-To: <591569@nixpkgs.nixlore.dev>
References: <591569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591569#issuecomment-7076944502
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591569`
Commit: [`31bee4d3593cd89783a093a8f483529cccd92b6a`](https://github.com/NixOS/nixpkgs/commit/31bee4d3593cd89783a093a8f483529cccd92b6a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/31bee4d3593cd89783a093a8f483529cccd92b6a..pull/591569/head))
Merge: [`fe6f0fa1a7368664b4e0806cd93b7e23f011ad1a`](https://github.com/NixOS/nixpkgs/commit/fe6f0fa1a7368664b4e0806cd93b7e23f011ad1a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45004993622/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2s9srgikc28930cxb91w9941qgd2942r-secrethound-1.3.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5r021pbwy881bmv2mad8049riym49gbb-secrethound-1.3.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- secrethound

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- secrethound

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- secrethound
