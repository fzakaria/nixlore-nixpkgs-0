From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidStudioPackages.canary: 2026.3.1.1 -> 2026.3.1.4
Date: Sun, 29 Nov 2026 23:49:21 +0000
Message-ID: <595244.c7264752063@nixpkgs.nixlore.dev>
In-Reply-To: <595244@nixpkgs.nixlore.dev>
References: <595244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595244#issuecomment-7264752063
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595244`
Commit: [`713608c96cb12b7dede0658917ca34f73a37a415`](https://github.com/NixOS/nixpkgs/commit/713608c96cb12b7dede0658917ca34f73a37a415) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/713608c96cb12b7dede0658917ca34f73a37a415..pull/595244/head))
Merge: [`dce7107f2a2b2ff338d1b9ec59f63a46df4a715d`](https://github.com/NixOS/nixpkgs/commit/dce7107f2a2b2ff338d1b9ec59f63a46df4a715d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46324724117/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i5ai6rjgdx5j33gxd9wg08xjdk7iwdq4-android-studio-canary-2026.3.1.4 \
  /nix/store/vzfp5ic5x4y5bi3bkzkz4qm2kalh6w64-android-studio-dev-2026.3.1.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xg5l5ql5j6chx2wmmcch3x5ip473p7r3-android-studio-dev-2026.3.1.4 \
  /nix/store/fvrklvmqf13fid114pi79izrwlffmzrl-android-studio-canary-2026.3.1.4
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- androidStudioPackages.dev
- androidStudioPackages.canary

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- androidStudioPackages.canary
- androidStudioPackages.dev
