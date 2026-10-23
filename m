From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poliedros: 1.5.3 -> 2.0.0
Date: Fri, 23 Oct 2026 12:37:20 +0000
Message-ID: <551351.c6365038352@nixpkgs.nixlore.dev>
In-Reply-To: <551351@nixpkgs.nixlore.dev>
References: <551351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551351#issuecomment-6365038352
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 551351`
Commit: [`e546703f35c08b0ce0cc499e908ec2e7a1d3fc35`](https://github.com/NixOS/nixpkgs/commit/e546703f35c08b0ce0cc499e908ec2e7a1d3fc35) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e546703f35c08b0ce0cc499e908ec2e7a1d3fc35..pull/551351/head))
Merge: [`5fd64bfecf19101b1ba2a0f525c999cbc4e59dc0`](https://github.com/NixOS/nixpkgs/commit/5fd64bfecf19101b1ba2a0f525c999cbc4e59dc0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39954174090/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k2nbqbdc2hgs0i9mrvz40450rr31i7pj-poliedros-2.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ccpsb5vb14r6n5cppypsszfb32qmv70y-poliedros-2.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1b4vm53lzl8sllwz3bv6vc78vky35cgw-poliedros-2.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- poliedros

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- poliedros

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- poliedros
