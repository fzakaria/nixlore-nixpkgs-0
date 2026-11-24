From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustic: 0.11.4 -> 0.12.0
Date: Tue, 24 Nov 2026 06:40:07 +0000
Message-ID: <592150.c7124169244@nixpkgs.nixlore.dev>
In-Reply-To: <592150@nixpkgs.nixlore.dev>
References: <592150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592150#issuecomment-7124169244
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592150`
Commit: [`f2cf122645eb7a5980395b95a88eb2c3cb21663e`](https://github.com/NixOS/nixpkgs/commit/f2cf122645eb7a5980395b95a88eb2c3cb21663e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f2cf122645eb7a5980395b95a88eb2c3cb21663e..pull/592150/head))
Merge: [`8832b4c3729ffe68f3c71ba89545f8fbb1ad4467`](https://github.com/NixOS/nixpkgs/commit/8832b4c3729ffe68f3c71ba89545f8fbb1ad4467)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45338163970/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ymir08i52z3s1g6a4mi75j7r0iz4vimq-rustic-0.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kf1xpwsf41p4gflcg89rb7khzj8zdcm7-rustic-0.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5jsfid68shc9dkjlcd1bgvlzz1p14xfq-rustic-0.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rustic

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rustic

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rustic
