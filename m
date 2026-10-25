From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vitess: 24.0.3 -> 24.0.5
Date: Sun, 25 Oct 2026 06:30:29 +0000
Message-ID: <569124.c6394403365@nixpkgs.nixlore.dev>
In-Reply-To: <569124@nixpkgs.nixlore.dev>
References: <569124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569124#issuecomment-6394403365
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 569124`
Commit: [`677ed48ec2e6fe4dfcab49e931c08dc9c90a85ef`](https://github.com/NixOS/nixpkgs/commit/677ed48ec2e6fe4dfcab49e931c08dc9c90a85ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/677ed48ec2e6fe4dfcab49e931c08dc9c90a85ef..pull/569124/head))
Merge: [`40566ff7bdcdb8e0d7f970af336e95982f81cea6`](https://github.com/NixOS/nixpkgs/commit/40566ff7bdcdb8e0d7f970af336e95982f81cea6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40168112607/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8a9g2lxilyb0ljd76bvnq3frfni34pyr-vitess-24.0.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/amz4j53zk86skglx7qfhjsvvimyh04yc-vitess-24.0.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1ixm1aby12z9lzaa127l7pvvz3pq1c1n-vitess-24.0.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vitess

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vitess

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vitess
