From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogh: 1235 -> 1247
Date: Tue, 29 Sep 2026 18:41:17 +0000
Message-ID: <568321.c5896407752@nixpkgs.nixlore.dev>
In-Reply-To: <568321@nixpkgs.nixlore.dev>
References: <568321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568321#issuecomment-5896407752
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 568321`
Commit: [`33e0e559c504c9b4b7404ea26b6eed8bd1b7eb44`](https://github.com/NixOS/nixpkgs/commit/33e0e559c504c9b4b7404ea26b6eed8bd1b7eb44) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/33e0e559c504c9b4b7404ea26b6eed8bd1b7eb44..pull/568321/head))
Merge: [`0b10a3021845dcae383f72cc187e045dc09f9da8`](https://github.com/NixOS/nixpkgs/commit/0b10a3021845dcae383f72cc187e045dc09f9da8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/36613142530/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fb64p8h6a1gldia0128lmrkdxlyyg2hp-gogh-1247
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ccnp89b1gda3cis1g0qvymx02z3fgan5-gogh-1247
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xir1f1xbq9r4xz733jdxa4i6qp8dcm28-gogh-1247
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gogh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gogh

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gogh
