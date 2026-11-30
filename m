From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbitcoin: 0.9.2 -> 0.10.0
Date: Mon, 30 Nov 2026 09:20:59 +0000
Message-ID: <595405.c7274081714@nixpkgs.nixlore.dev>
In-Reply-To: <595405@nixpkgs.nixlore.dev>
References: <595405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595405#issuecomment-7274081714
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595405`
Commit: [`3d7fba6a99f26ae8d75e502ea15f7e25d06fd466`](https://github.com/NixOS/nixpkgs/commit/3d7fba6a99f26ae8d75e502ea15f7e25d06fd466) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3d7fba6a99f26ae8d75e502ea15f7e25d06fd466..pull/595405/head))
Merge: [`dd8a35d6e410653e3128d82e699ac8e303fa2e09`](https://github.com/NixOS/nixpkgs/commit/dd8a35d6e410653e3128d82e699ac8e303fa2e09)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46387341603/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gyzwkqgwsw2kldiignnfijs5qf1m3g6v-rbitcoin-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s31y9rk38am13hijrc76psdhkhzh737g-rbitcoin-0.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h8z59gl4jdbchbnfd3b3cf95jzl0vmav-rbitcoin-0.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rbitcoin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rbitcoin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rbitcoin
