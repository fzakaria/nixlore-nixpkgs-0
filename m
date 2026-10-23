From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-desktop: 1.15.1 -> 1.16.0
Date: Fri, 23 Oct 2026 22:33:09 +0000
Message-ID: <577421.c6376055201@nixpkgs.nixlore.dev>
In-Reply-To: <577421@nixpkgs.nixlore.dev>
References: <577421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577421#issuecomment-6376055201
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577421`
Commit: [`15e069f14be4acbf4625188cd18d95726ed8ebf0`](https://github.com/NixOS/nixpkgs/commit/15e069f14be4acbf4625188cd18d95726ed8ebf0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/15e069f14be4acbf4625188cd18d95726ed8ebf0..pull/577421/head))
Merge: [`28671d0b9d3dd9bb6ea92cbb538978c6828ce340`](https://github.com/NixOS/nixpkgs/commit/28671d0b9d3dd9bb6ea92cbb538978c6828ce340)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40033654361/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d1nlc79yqk5axi2q83fcp9421h29mnxs-protonmail-desktop-1.16.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1r2mcf8qi0jga98wmjm1n96i31blhm6b-protonmail-desktop-1.16.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- protonmail-desktop

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- protonmail-desktop
