From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labwc: 0.20.2 -> 0.20.3
Date: Tue, 03 Nov 2026 05:45:04 +0000
Message-ID: <581145.c6596440220@nixpkgs.nixlore.dev>
In-Reply-To: <581145@nixpkgs.nixlore.dev>
References: <581145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581145#issuecomment-6596440220
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581145`
Commit: [`309aeb878c882b8c139cc3117265ef5add68b714`](https://github.com/NixOS/nixpkgs/commit/309aeb878c882b8c139cc3117265ef5add68b714) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/309aeb878c882b8c139cc3117265ef5add68b714..pull/581145/head))
Merge: [`c8fb6efeb2ed4af51792c361150c7a3f2ab2d97b`](https://github.com/NixOS/nixpkgs/commit/c8fb6efeb2ed4af51792c361150c7a3f2ab2d97b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41585456999/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0qrbq8183c6wf091vzq13wjb9l9an9qd-labwc-0.20.3 \
  /nix/store/mjdbrzzvn5mqcfqj3jq180v3vfxw0vz6-labwc-0.20.3-doc \
  /nix/store/02cjyml509gd2lrr6932k6x0hzjrl4c5-labwc-0.20.3-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fyxvjxvj26vww8nvzr0j47yyw9avarwl-labwc-0.20.3 \
  /nix/store/3sn9vhs57kmdb39vin960xc9aqjflgy9-labwc-0.20.3-doc \
  /nix/store/d1n0hxvskgcpgrwnqds4m19cn8by13q3-labwc-0.20.3-man
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- labwc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- labwc
