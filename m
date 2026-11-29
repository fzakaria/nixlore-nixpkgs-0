From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-deny: 0.21.0 -> 0.22.2
Date: Sun, 29 Nov 2026 01:38:25 +0000
Message-ID: <594629.c7248916677@nixpkgs.nixlore.dev>
In-Reply-To: <594629@nixpkgs.nixlore.dev>
References: <594629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594629#issuecomment-7248916677
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594629`
Commit: [`c41b67be3fc9dc9f4f00304c08cda27639449d1f`](https://github.com/NixOS/nixpkgs/commit/c41b67be3fc9dc9f4f00304c08cda27639449d1f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c41b67be3fc9dc9f4f00304c08cda27639449d1f..pull/594629/head))
Merge: [`dc14cbce785fa4181a88901c1c1f78cb57e96049`](https://github.com/NixOS/nixpkgs/commit/dc14cbce785fa4181a88901c1c1f78cb57e96049)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46208600428/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0zchyrlmnaa1906ad3n40f8fvmx7fqic-cargo-deny-0.22.2 \
  /nix/store/9jzivgc0jyqq69vrfzqdc867k2k1n3rg-servo-0.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/na424rb1ri19qcsmkjscp2zp8v2wvqkn-cargo-deny-0.22.2 \
  /nix/store/5hd451a9346v5k7v8c0gcph53zan4q9b-servo-0.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3yvlmjksknr66vppy5dk3s44y626qnxq-cargo-deny-0.22.2 \
  /nix/store/ghfm8xg8hyh8451agssslvilfd8gpzmz-servo-0.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- cargo-deny
- servo

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- cargo-deny
- servo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- cargo-deny
- servo
