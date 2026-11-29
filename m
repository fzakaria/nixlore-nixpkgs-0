From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flix: 0.80.0 -> 0.81.0
Date: Sun, 29 Nov 2026 23:53:22 +0000
Message-ID: <595227.c7264802576@nixpkgs.nixlore.dev>
In-Reply-To: <595227@nixpkgs.nixlore.dev>
References: <595227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595227#issuecomment-7264802576
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595227`
Commit: [`9d1c03d0c50fc59312fb347e2b3a0203fd6dd352`](https://github.com/NixOS/nixpkgs/commit/9d1c03d0c50fc59312fb347e2b3a0203fd6dd352) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9d1c03d0c50fc59312fb347e2b3a0203fd6dd352..pull/595227/head))
Merge: [`c26fd5319137ef525d32a8ccfb959b9ee084eec5`](https://github.com/NixOS/nixpkgs/commit/c26fd5319137ef525d32a8ccfb959b9ee084eec5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46325002279/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cj2c0n1b1l3zyr9z9r0b4aaizwq7fmyr-flix-0.81.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m7g0lqk354kl484jpzpi87vn9q2xf4mx-flix-0.81.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3czbfnl88i9wx0vdzfk0fsbsl7jswfkq-flix-0.81.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- flix

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- flix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- flix
