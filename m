From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riotx: 1.15.4 -> 2.0.0
Date: Tue, 24 Nov 2026 04:18:47 +0000
Message-ID: <592399.c7121903037@nixpkgs.nixlore.dev>
In-Reply-To: <592399@nixpkgs.nixlore.dev>
References: <592399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592399#issuecomment-7121903037
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592399`
Commit: [`bba4136a48d7dcdb7377998eba4e829511b8a7b1`](https://github.com/NixOS/nixpkgs/commit/bba4136a48d7dcdb7377998eba4e829511b8a7b1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bba4136a48d7dcdb7377998eba4e829511b8a7b1..pull/592399/head))
Merge: [`a06d3cad34394c31a2e5c56d23f5a6a35219f851`](https://github.com/NixOS/nixpkgs/commit/a06d3cad34394c31a2e5c56d23f5a6a35219f851)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45324941840/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/73gp7v2y9frj3znbxrzv0v4qaizrvbjd-riotx-2.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zwfm4yhb2jzqhxd9vvy1b8sfg0p7qcgn-riotx-2.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m12gc226q9h37db1d2c8c38gz40svaw8-riotx-2.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- riotx

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- riotx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- riotx
