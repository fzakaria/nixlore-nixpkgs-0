From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: 8.7.0 -> 8.8.1
Date: Fri, 23 Oct 2026 03:26:02 +0000
Message-ID: <558950.c6356642829@nixpkgs.nixlore.dev>
In-Reply-To: <558950@nixpkgs.nixlore.dev>
References: <558950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558950#issuecomment-6356642829
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558950`
Commit: [`81543d8e838e138be6f84bd687d4b0130ab47303`](https://github.com/NixOS/nixpkgs/commit/81543d8e838e138be6f84bd687d4b0130ab47303) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/81543d8e838e138be6f84bd687d4b0130ab47303..pull/558950/head))
Merge: [`f63376b06fe3651e82798fea7f5fa78a7f4e532c`](https://github.com/NixOS/nixpkgs/commit/f63376b06fe3651e82798fea7f5fa78a7f4e532c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39892608444/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wwkp79ialpcarglbk1svcv40s7rrnbxi-bazel-8.8.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vy97a2z09p6gqfba5fjbb5bxdw9n8a72-bazel-8.8.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bazel_8

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bazel_8

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- bazel_8
