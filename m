From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.leanclient: 0.12.0 -> 0.13.0
Date: Fri, 23 Oct 2026 17:43:18 +0000
Message-ID: <544816.c6371076190@nixpkgs.nixlore.dev>
In-Reply-To: <544816@nixpkgs.nixlore.dev>
References: <544816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544816#issuecomment-6371076190
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 544816`
Commit: [`e5babaa1a5183b39689bcd797571bb5c6027d820`](https://github.com/NixOS/nixpkgs/commit/e5babaa1a5183b39689bcd797571bb5c6027d820) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e5babaa1a5183b39689bcd797571bb5c6027d820..pull/544816/head))
Merge: [`24a99c9585b51eaeb6c7178cc2a9f8bc0441c7e3`](https://github.com/NixOS/nixpkgs/commit/24a99c9585b51eaeb6c7178cc2a9f8bc0441c7e3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39996677972/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/km65h0iyyz72gibxajgg9lxm06wv0ly9-lean-lsp-mcp-0.31.0-dist \
  /nix/store/m2q6ff18y0zkibdvspgg3x6jn84mr4p9-lean-lsp-mcp-0.31.0 \
  /nix/store/vfzcw7nvva46zj6jw6pb00is4izjfmpw-python3.14-leanclient-0.13.0 \
  /nix/store/3wjnihi4j58sva2ylvyapdqlx3bj24a2-python3.13-leanclient-0.13.0 \
  /nix/store/ndq4r8z0xlrigffabvrxm1vbgy02b47k-python3.14-leanclient-0.13.0-dist \
  /nix/store/xqc46cziv5rvq3gnlsjp4n3740gn954n-python3.13-leanclient-0.13.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7ibz02ry19282ys4h14nv13c8j3vxzdz-python3.14-leanclient-0.13.0 \
  /nix/store/w6n2n7wi7fhnvnm5w2gjnhl05zczhqjw-python3.13-leanclient-0.13.0 \
  /nix/store/flr2pcawwlf7dxzj7pz6kcpkagrl4fyz-python3.13-leanclient-0.13.0-dist \
  /nix/store/l34hpwmlraxlkwpmjp432kc9if4l19h9-python3.14-leanclient-0.13.0-dist \
  /nix/store/8fwi1195x79vgjvcw256zkyqi35m8z76-lean-lsp-mcp-0.31.0 \
  /nix/store/2nk4c4y7mxq25ird9k07d8mgss03gw2p-lean-lsp-mcp-0.31.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ajfr16m32qqk45qj44h86qbpmlancpps-python3.13-leanclient-0.13.0-dist \
  /nix/store/9jkifzsl9dndab2f17bzy9qhf4kp454r-python3.13-leanclient-0.13.0 \
  /nix/store/6axq39lbirqqd8gkf5n69njbgnxczyds-lean-lsp-mcp-0.31.0 \
  /nix/store/mc71k7d7rs6hdb9j0zr7gwskvcg1ns1f-lean-lsp-mcp-0.31.0-dist \
  /nix/store/0vlzg5gnwsmcnyb9gjsnqy5srjpj1l2h-python3.14-leanclient-0.13.0 \
  /nix/store/gglv8xmf3f97xv85c7awfxdlygn0f9b2-python3.14-leanclient-0.13.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.leanclient
- python313Packages.leanclient
- lean-lsp-mcp

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.leanclient
- python313Packages.leanclient
- lean-lsp-mcp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- lean-lsp-mcp
- python313Packages.leanclient
- python314Packages.leanclient
