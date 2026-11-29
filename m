From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chainsaw: 2.18.0 -> 2.18.1
Date: Sun, 29 Nov 2026 23:52:14 +0000
Message-ID: <595254.c7264788114@nixpkgs.nixlore.dev>
In-Reply-To: <595254@nixpkgs.nixlore.dev>
References: <595254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595254#issuecomment-7264788114
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595254`
Commit: [`efc374355b53d828db420dc867085bda86e119e9`](https://github.com/NixOS/nixpkgs/commit/efc374355b53d828db420dc867085bda86e119e9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/efc374355b53d828db420dc867085bda86e119e9..pull/595254/head))
Merge: [`c7ef351dca667993add6ee279a086371f1adb262`](https://github.com/NixOS/nixpkgs/commit/c7ef351dca667993add6ee279a086371f1adb262)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46324546303/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wqshzwv2d72b2jjswzh11gfxvhkbcx5j-chainsaw-2.18.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r4wq4vw8jp7gaznhkrsmfckr4864mpdr-chainsaw-2.18.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4ydvccsppq48s8bf48jwm9gxnzk1pfni-chainsaw-2.18.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- chainsaw

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- chainsaw

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chainsaw
