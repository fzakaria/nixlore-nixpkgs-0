From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaniko: 1.25.22 -> 1.25.25
Date: Tue, 24 Nov 2026 04:38:44 +0000
Message-ID: <592175.c7122208492@nixpkgs.nixlore.dev>
In-Reply-To: <592175@nixpkgs.nixlore.dev>
References: <592175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592175#issuecomment-7122208492
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592175`
Commit: [`3d4836118ac88f2904af20a8280bfe7722634846`](https://github.com/NixOS/nixpkgs/commit/3d4836118ac88f2904af20a8280bfe7722634846) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3d4836118ac88f2904af20a8280bfe7722634846..pull/592175/head))
Merge: [`5a2a61033718c34dc98d160a87d3a2c0b9206af4`](https://github.com/NixOS/nixpkgs/commit/5a2a61033718c34dc98d160a87d3a2c0b9206af4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45327358283/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5jzj288k3095g4f5bbf3b4yc40yggk3j-kaniko-1.25.24
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bk9lc2nhy6py9idkc5mmzrf25k2vypcm-kaniko-1.25.24
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kaniko

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kaniko
