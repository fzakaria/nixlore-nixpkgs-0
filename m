From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepseek-harness: 0.2.2-rc.3 -> 0.2.3-alpha.4
Date: Sun, 29 Nov 2026 05:53:59 +0000
Message-ID: <594873.c7251524915@nixpkgs.nixlore.dev>
In-Reply-To: <594873@nixpkgs.nixlore.dev>
References: <594873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594873#issuecomment-7251524915
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594873`
Commit: [`1d4d5e257dabe6570ce01e36c92025a94810a8a4`](https://github.com/NixOS/nixpkgs/commit/1d4d5e257dabe6570ce01e36c92025a94810a8a4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1d4d5e257dabe6570ce01e36c92025a94810a8a4..pull/594873/head))
Merge: [`03eed034aa1496db83dfbf5412e2ffd743326469`](https://github.com/NixOS/nixpkgs/commit/03eed034aa1496db83dfbf5412e2ffd743326469)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46230104549/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f0ws0982q2vck69r922213n8m1bnr61m-deepseek-harness-0.2.3-alpha.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fr8b74w0l3mhdvirzamwlzzq36sdyymr-deepseek-harness-0.2.3-alpha.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- deepseek-harness

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- deepseek-harness
