From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hk: 2.13.0 -> 2.14.0
Date: Mon, 30 Nov 2026 09:06:34 +0000
Message-ID: <595433.c7273752583@nixpkgs.nixlore.dev>
In-Reply-To: <595433@nixpkgs.nixlore.dev>
References: <595433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595433#issuecomment-7273752583
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595433`
Commit: [`785c274232151f7cfbbdf1d3f360393200150624`](https://github.com/NixOS/nixpkgs/commit/785c274232151f7cfbbdf1d3f360393200150624) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/785c274232151f7cfbbdf1d3f360393200150624..pull/595433/head))
Merge: [`4d07b842fed502f258272f0883cfcc1e43df665c`](https://github.com/NixOS/nixpkgs/commit/4d07b842fed502f258272f0883cfcc1e43df665c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46384724598/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/59p6v1x0sc0m9paj0xhwi45wdai8z4f4-hk-2.14.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ah88374x616mv3pnrrh5xpfc2fpjnwis-hk-2.14.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r9c7gbd9sppr2x26d2sm58gm7pw2cpkl-hk-2.14.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hk

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hk

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hk
