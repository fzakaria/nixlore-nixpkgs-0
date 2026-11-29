From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminus-rs: 3.8.0 -> 3.10.0
Date: Sun, 29 Nov 2026 06:44:47 +0000
Message-ID: <594829.c7252042895@nixpkgs.nixlore.dev>
In-Reply-To: <594829@nixpkgs.nixlore.dev>
References: <594829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594829#issuecomment-7252042895
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594829`
Commit: [`440035d84c5e10aa55995bb8f0b20dc16be04f0d`](https://github.com/NixOS/nixpkgs/commit/440035d84c5e10aa55995bb8f0b20dc16be04f0d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/440035d84c5e10aa55995bb8f0b20dc16be04f0d..pull/594829/head))
Merge: [`9567dd597763b41b063dd28617c0ec5f47fc4f5a`](https://github.com/NixOS/nixpkgs/commit/9567dd597763b41b063dd28617c0ec5f47fc4f5a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46233212941/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v4j710m92kd9x336a3d85lwv4wnwimby-terminus-rs-3.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zk6dzpllssyd1w5gxgbl04jql53axmqw-terminus-rs-3.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2bincqy8gf3b7pamnl309mi4jv3m0g8s-terminus-rs-3.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- terminus-rs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- terminus-rs

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- terminus-rs
