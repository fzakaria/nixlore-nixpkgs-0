From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-pass: 1.42.0 -> 1.43.0
Date: Sat, 07 Nov 2026 09:15:38 +0000
Message-ID: <583872.c6704942898@nixpkgs.nixlore.dev>
In-Reply-To: <583872@nixpkgs.nixlore.dev>
References: <583872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583872#issuecomment-6704942898
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 583872`
Commit: [`ead0d7a33364cc4fb0d1d02ab434d192fc75b22c`](https://github.com/NixOS/nixpkgs/commit/ead0d7a33364cc4fb0d1d02ab434d192fc75b22c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ead0d7a33364cc4fb0d1d02ab434d192fc75b22c..pull/583872/head))
Merge: [`515df0725d2733462027aa6414a2467ab8398d9e`](https://github.com/NixOS/nixpkgs/commit/515df0725d2733462027aa6414a2467ab8398d9e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42358454821/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2l6n4wd4kc6b7c2q9zpn5iignixwpxry-proton-pass-1.43.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4pw2z8xwgfnzgvzvswly0h9vkqs4n2cj-proton-pass-1.43.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- proton-pass

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- proton-pass
