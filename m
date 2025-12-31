From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usb-modeswitch: 2.6.0 -> 2.6.2, cleanup
Date: Wed, 31 Dec 2025 04:54:11 +0000
Message-ID: <475484.c3701444201@nixpkgs.nixlore.dev>
In-Reply-To: <475484@nixpkgs.nixlore.dev>
References: <475484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475484#issuecomment-3701444201
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475484`
Commit: [`f9298658c4822bb40d10ac5b4bdf040148177237`](https://github.com/NixOS/nixpkgs/commit/f9298658c4822bb40d10ac5b4bdf040148177237) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f9298658c4822bb40d10ac5b4bdf040148177237..pull/475484/head))
Merge: [`11609a8dbfc31b3c2c8ac8645669486d6f9eb70e`](https://github.com/NixOS/nixpkgs/commit/11609a8dbfc31b3c2c8ac8645669486d6f9eb70e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/20612294769

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475484-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b8zdcylr1hqnq1g2ipgm6ji22d4jf12f-usb-modeswitch-data-20191128 \
  /nix/store/rj88ghx5v87blak6g0df4hhf41ki83v6-usb-modeswitch-2.6.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475484-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cb2nkx6w1cjlj1akqhpg5f07qkafapvp-usb-modeswitch-2.6.2 \
  /nix/store/b42j31l2q9bmf9rxxg5hcjlbv92pyyqk-usb-modeswitch-data-20191128
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- usb-modeswitch
- usb-modeswitch-data

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- usb-modeswitch
- usb-modeswitch-data
