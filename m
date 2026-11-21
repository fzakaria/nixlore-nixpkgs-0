From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superfile: 1.6.0 -> 1.6.1
Date: Sat, 21 Nov 2026 22:03:24 +0000
Message-ID: <591404.c7069907707@nixpkgs.nixlore.dev>
In-Reply-To: <591404@nixpkgs.nixlore.dev>
References: <591404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591404#issuecomment-7069907707
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591404`
Commit: [`f64495f9298454f2d5755c92a77294f08b7cfcc2`](https://github.com/NixOS/nixpkgs/commit/f64495f9298454f2d5755c92a77294f08b7cfcc2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f64495f9298454f2d5755c92a77294f08b7cfcc2..pull/591404/head))
Merge: [`8b57dad1cd889b9ac2704c02c0663539f817d2a3`](https://github.com/NixOS/nixpkgs/commit/8b57dad1cd889b9ac2704c02c0663539f817d2a3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44953829767/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6x935ycw3jqxjvnnyjbm8zncipmsh50v-superfile-1.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- superfile

---
### `aarch64-linux`

  :x: 1 package failed to build:

- superfile

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- superfile
