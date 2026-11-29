From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yara-x: 1.23.0 -> 1.25.0
Date: Sun, 29 Nov 2026 01:28:20 +0000
Message-ID: <594600.c7248803698@nixpkgs.nixlore.dev>
In-Reply-To: <594600@nixpkgs.nixlore.dev>
References: <594600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594600#issuecomment-7248803698
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594600`
Commit: [`9fb3c83c574a20f1536b1715e8cec446f99da84b`](https://github.com/NixOS/nixpkgs/commit/9fb3c83c574a20f1536b1715e8cec446f99da84b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9fb3c83c574a20f1536b1715e8cec446f99da84b..pull/594600/head))
Merge: [`c0f58e85309c9bae06abf2fd127bfcaafd7d6d41`](https://github.com/NixOS/nixpkgs/commit/c0f58e85309c9bae06abf2fd127bfcaafd7d6d41)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46208900526/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k4ji9x15bs5a2flibywfdg0cf1fjrf7v-python3.13-yara-x-1.25.0-dist \
  /nix/store/f424077lzd3jhwmfv9yrvnwzaa8y1m8c-python3.14-yara-x-1.25.0-dist \
  /nix/store/8p5mldgwlh9cczikqi46s2m53gcpwp9x-python3.13-yara-x-1.25.0 \
  /nix/store/xhsblqrsqc4v50pn12rzcv33sfzb0gp5-python3.14-yara-x-1.25.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bw27ps5ggfnz81kdb6ysprspm1n7ycwv-python3.13-yara-x-1.25.0-dist \
  /nix/store/ggzbj0k2svhfhxbbyixg1j090r23d2ap-python3.13-yara-x-1.25.0 \
  /nix/store/7n8pc4hjyq0az5d8jvbha5knw06apmdx-python3.14-yara-x-1.25.0 \
  /nix/store/m98xaxr92pqz91xk2fjxmqx17c2m5pc2-python3.14-yara-x-1.25.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wxdmmy8b80xjgp5wwh76bg40fx47h4kj-python3.13-yara-x-1.25.0-dist \
  /nix/store/18nj8v9rynavxdjf0xdyvfbxx5c3a7wl-python3.14-yara-x-1.25.0-dist \
  /nix/store/mvxpi9mk8cd3asl71d2v8s2yfnjiflgb-python3.13-yara-x-1.25.0 \
  /nix/store/zgq3cbg672mrhdffg3bdkq0c19ngv3nq-python3.14-yara-x-1.25.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.yara-x
- python313Packages.yara-x

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.yara-x
- python313Packages.yara-x

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.yara-x
- python314Packages.yara-x
