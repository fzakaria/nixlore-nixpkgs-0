From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidStudioPackages.canary: 2026.2.3.1 -> 2026.2.3.3
Date: Sat, 07 Nov 2026 09:01:51 +0000
Message-ID: <584003.c6704805614@nixpkgs.nixlore.dev>
In-Reply-To: <584003@nixpkgs.nixlore.dev>
References: <584003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584003#issuecomment-6704805614
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584003`
Commit: [`b00c2e856e57ce1338c020ed391a056fc49427e4`](https://github.com/NixOS/nixpkgs/commit/b00c2e856e57ce1338c020ed391a056fc49427e4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b00c2e856e57ce1338c020ed391a056fc49427e4..pull/584003/head))
Merge: [`84afe76d14aa1e02617341e5bf15a52d528425a7`](https://github.com/NixOS/nixpkgs/commit/84afe76d14aa1e02617341e5bf15a52d528425a7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42357144326/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/byfy12kf0dyw66777v9fp2dga7fc1lmr-android-studio-dev-2026.2.3.3 \
  /nix/store/c0kg7swa704dacy6zv17rdwgdk0m7h4d-android-studio-canary-2026.2.3.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ar6fss2qmsbnbwvxbbgr63firwgk3sn1-android-studio-dev-2026.2.3.3 \
  /nix/store/jnvfii5c3manxilzddhgla1h1paajagh-android-studio-canary-2026.2.3.3
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- androidStudioPackages.canary
- androidStudioPackages.dev

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- androidStudioPackages.canary
- androidStudioPackages.dev
