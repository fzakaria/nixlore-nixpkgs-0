From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmrig-mo: 6.26.0-mo5 -> 6.27.0-mo1
Date: Tue, 24 Nov 2026 06:58:42 +0000
Message-ID: <592103.c7124485753@nixpkgs.nixlore.dev>
In-Reply-To: <592103@nixpkgs.nixlore.dev>
References: <592103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592103#issuecomment-7124485753
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592103`
Commit: [`baf35280c4d3665a36c77593707d538fa96892ea`](https://github.com/NixOS/nixpkgs/commit/baf35280c4d3665a36c77593707d538fa96892ea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/baf35280c4d3665a36c77593707d538fa96892ea..pull/592103/head))
Merge: [`51acaee5aaae3f949d0b4a6de5b6a3f0df5ef954`](https://github.com/NixOS/nixpkgs/commit/51acaee5aaae3f949d0b4a6de5b6a3f0df5ef954)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45342223892/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w8k3h9ac2wir3khf2mbdwc4rl5cg675x-xmrig-mo-6.27.0-mo1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7fgm41myahn4zijxljn613f7c0yy9qqr-xmrig-mo-6.27.0-mo1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9n6h8dgs8y0jhdi7zg7gbapz82m2aiwc-xmrig-mo-6.27.0-mo1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xmrig-mo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xmrig-mo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- xmrig-mo
