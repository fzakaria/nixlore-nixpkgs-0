From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpf-check: 3.11.1 -> 3.12.0
Date: Fri, 27 Nov 2026 12:07:53 +0000
Message-ID: <594013.c7217875126@nixpkgs.nixlore.dev>
In-Reply-To: <594013@nixpkgs.nixlore.dev>
References: <594013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594013#issuecomment-7217875126
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594013`
Commit: [`bb1a441faa29648e04f701d4be7b1da79d2607de`](https://github.com/NixOS/nixpkgs/commit/bb1a441faa29648e04f701d4be7b1da79d2607de) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bb1a441faa29648e04f701d4be7b1da79d2607de..pull/594013/head))
Merge: [`7b14f37ec25730c2a2d94e6c29dfb84a6dcf8e24`](https://github.com/NixOS/nixpkgs/commit/7b14f37ec25730c2a2d94e6c29dfb84a6dcf8e24)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45994551084/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l0l7ncgscpfmm9lnaynslkif4hcwlpyb-mpf-check-3.12.0 \
  /nix/store/ir5zdiwkchbjglxdyrdilzjvd7frink8-redumper-gui-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c86hgynjsvqnk7gxr0fq2fycil5xzr3c-mpf-check-3.12.0 \
  /nix/store/zh8b3vhhpkmqx93p27jfpfd3q944kzms-redumper-gui-1.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- mpf-check
- redumper-gui

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- mpf-check
- redumper-gui

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- mpf-check
- redumper-gui
