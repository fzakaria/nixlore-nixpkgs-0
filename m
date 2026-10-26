From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyssh: 20260601 -> 20261016
Date: Mon, 26 Oct 2026 04:16:58 +0000
Message-ID: <562487.c6408105087@nixpkgs.nixlore.dev>
In-Reply-To: <562487@nixpkgs.nixlore.dev>
References: <562487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562487#issuecomment-6408105087
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562487`
Commit: [`f43bf333c53922f00c3559b5c943df329dd479c7`](https://github.com/NixOS/nixpkgs/commit/f43bf333c53922f00c3559b5c943df329dd479c7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f43bf333c53922f00c3559b5c943df329dd479c7..pull/562487/head))
Merge: [`6133aa8b3c99a9306ac0a34cfe4ecefe5b286da2`](https://github.com/NixOS/nixpkgs/commit/6133aa8b3c99a9306ac0a34cfe4ecefe5b286da2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40267338165/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b6wyf1mx9rfaiswijqi2f54dgc8hpllz-tinyssh-20261016
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kkgzcgpcxdnwr98kk27nfdsafsaz923v-tinyssh-20261016
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xcfhs9h1aljzf5kdiaqphik1amv8lijm-tinyssh-20261016
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tinyssh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tinyssh

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tinyssh
