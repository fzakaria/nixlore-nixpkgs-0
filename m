From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagineer: 0.24.0 -> 0.25.1
Date: Tue, 24 Nov 2026 07:09:22 +0000
Message-ID: <592095.c7124680408@nixpkgs.nixlore.dev>
In-Reply-To: <592095@nixpkgs.nixlore.dev>
References: <592095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592095#issuecomment-7124680408
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592095`
Commit: [`5c2e448353f3d440c0a6e5c174a6f128713c4f3a`](https://github.com/NixOS/nixpkgs/commit/5c2e448353f3d440c0a6e5c174a6f128713c4f3a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c2e448353f3d440c0a6e5c174a6f128713c4f3a..pull/592095/head))
Merge: [`40edf07dc5acfc5a92313693337025f20046f32a`](https://github.com/NixOS/nixpkgs/commit/40edf07dc5acfc5a92313693337025f20046f32a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45342690768/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/47kz8a9fvhqj5m4kza5q2lq35flbid7i-imagineer-0.25.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4rxc4m78v9f9h34mbx6q1dqr21vkqafc-imagineer-0.25.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k6dqz5md1ncbavbdnbam0fl4fl1x4k81-imagineer-0.25.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- imagineer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- imagineer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- imagineer
