From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goshs: 2.1.8 -> 2.1.9
Date: Tue, 24 Nov 2026 06:21:36 +0000
Message-ID: <592149.c7123851603@nixpkgs.nixlore.dev>
In-Reply-To: <592149@nixpkgs.nixlore.dev>
References: <592149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592149#issuecomment-7123851603
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592149`
Commit: [`0218e4b978b0cea05eb03db45862c82d3d6064bd`](https://github.com/NixOS/nixpkgs/commit/0218e4b978b0cea05eb03db45862c82d3d6064bd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0218e4b978b0cea05eb03db45862c82d3d6064bd..pull/592149/head))
Merge: [`98550082f9ab01c7f46d75d2fc8b901d58ed9a37`](https://github.com/NixOS/nixpkgs/commit/98550082f9ab01c7f46d75d2fc8b901d58ed9a37)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45338250401/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2p2nzcn63dvb05rlkh51xww59abzkrd6-goshs-2.1.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/llgq3i77a5clhm2zg596mg70brjj2r4h-goshs-2.1.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- goshs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- goshs

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- goshs
