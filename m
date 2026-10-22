From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcomet: 2.21.2 -> 2.23.1
Date: Thu, 22 Oct 2026 01:41:30 +0000
Message-ID: <566798.c6330624762@nixpkgs.nixlore.dev>
In-Reply-To: <566798@nixpkgs.nixlore.dev>
References: <566798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566798#issuecomment-6330624762
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566798`
Commit: [`2a5bfc8952bf00c31084c4f2bd7ca2bd49469d6c`](https://github.com/NixOS/nixpkgs/commit/2a5bfc8952bf00c31084c4f2bd7ca2bd49469d6c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2a5bfc8952bf00c31084c4f2bd7ca2bd49469d6c..pull/566798/head))
Merge: [`c96df8380a07c71fd74f4e4cdf69db3b89e41578`](https://github.com/NixOS/nixpkgs/commit/c96df8380a07c71fd74f4e4cdf69db3b89e41578)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39706601660/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qhqw5h5xh4b31k5nqgvk5ndfahcn6q31-bitcomet-2.23.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bitcomet

---
### `aarch64-linux`

  :x: 1 package failed to build:

- bitcomet

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
