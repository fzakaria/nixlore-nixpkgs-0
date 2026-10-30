From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sylkserver: 6.6.0 -> 7.1.0
Date: Fri, 30 Oct 2026 05:57:16 +0000
Message-ID: <579901.c6516090794@nixpkgs.nixlore.dev>
In-Reply-To: <579901@nixpkgs.nixlore.dev>
References: <579901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579901#issuecomment-6516090794
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579901`
Commit: [`456815132235b3502cea0a92a0a4046f448d9205`](https://github.com/NixOS/nixpkgs/commit/456815132235b3502cea0a92a0a4046f448d9205) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/456815132235b3502cea0a92a0a4046f448d9205..pull/579901/head))
Merge: [`73a939bd05adb98a91ee46a2dd0c6eb0b00f765e`](https://github.com/NixOS/nixpkgs/commit/73a939bd05adb98a91ee46a2dd0c6eb0b00f765e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41011065258/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7vbz71iygbrdwn0gy2z3ac593p05f0p4-sylkserver-7.0.0 \
  /nix/store/4jhdyx3jz52xnl8ns33a6m78ss62ngkf-sylkserver-7.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8ppsfinaqqwpi4szgvb4i9cwj4f0d1qy-sylkserver-7.0.0-dist \
  /nix/store/pb680p1n291vjxrj8779wgjiyrn79pwk-sylkserver-7.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sylkserver

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sylkserver
