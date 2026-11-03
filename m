From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarlz: 0.30 -> 0.33
Date: Tue, 03 Nov 2026 12:33:43 +0000
Message-ID: <572310.c6603892171@nixpkgs.nixlore.dev>
In-Reply-To: <572310@nixpkgs.nixlore.dev>
References: <572310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572310#issuecomment-6603892171
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 572310`
Commit: [`c4eefb007c710cd1e6e6d2ce93a21a623d014a27`](https://github.com/NixOS/nixpkgs/commit/c4eefb007c710cd1e6e6d2ce93a21a623d014a27) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c4eefb007c710cd1e6e6d2ce93a21a623d014a27..pull/572310/head))
Merge: [`2aed02ed4db287cd83d77d888d28ba0353a0de12`](https://github.com/NixOS/nixpkgs/commit/2aed02ed4db287cd83d77d888d28ba0353a0de12)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41634558099/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j23ckg65ibb5qi96dknb7z966lqzsfia-tarlz-0.32.2 \
  /nix/store/whdxijdfd82rjbz8bg71l8h2rc03kl77-tarlz-0.32.2-man \
  /nix/store/61wyb8f8rmhl8vs32dp3bgm150c2l4p1-tarlz-0.32.2-info
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ab13fv3aaf3h2n66h1799lmf7321jlwr-tarlz-0.32.2-man \
  /nix/store/pdzydzv14pq5s9w7pq5kzqfnks7y8245-tarlz-0.32.2 \
  /nix/store/4bdfji8jvnz4v4iz09pphnxfwyd4izcr-tarlz-0.32.2-info
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1fc4qma8p520s7s51dr3q8axzpz5qmxp-tarlz-0.32.2 \
  /nix/store/60rkgx7p4kypjv6zpr61h6n14ra47si0-tarlz-0.32.2-man \
  /nix/store/2azsjf04qf5b2bwga22snp4n7wss8ybg-tarlz-0.32.2-info
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tarlz

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tarlz

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tarlz
