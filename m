From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dayon: 19.0.0 -> 19.0.1
Date: Fri, 20 Nov 2026 21:21:18 +0000
Message-ID: <590732.c7050917603@nixpkgs.nixlore.dev>
In-Reply-To: <590732@nixpkgs.nixlore.dev>
References: <590732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590732#issuecomment-7050917603
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590732`
Commit: [`c95dd7dbfa571dd029f5330c203e757228bd88cc`](https://github.com/NixOS/nixpkgs/commit/c95dd7dbfa571dd029f5330c203e757228bd88cc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c95dd7dbfa571dd029f5330c203e757228bd88cc..pull/590732/head))
Merge: [`ec89370ba1da46980e3bf6f2d8f5e52c422d2177`](https://github.com/NixOS/nixpkgs/commit/ec89370ba1da46980e3bf6f2d8f5e52c422d2177)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44818615721/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v5qfmfvfq0zaik346wddp7mb1a74c390-dayon-19.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9i3cl2bgzkvppaic17q0r8is718cqjd9-dayon-19.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r1k69mp81iw456a2z1px953b58qlvh3h-dayon-19.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dayon

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dayon

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dayon
