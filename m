From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-nextcloud-exporter: 0.9.1 -> 0.9.2
Date: Mon, 19 Oct 2026 07:01:29 +0000
Message-ID: <575720.c6261610073@nixpkgs.nixlore.dev>
In-Reply-To: <575720@nixpkgs.nixlore.dev>
References: <575720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575720#issuecomment-6261610073
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575720`
Commit: [`e4504f988cdb70d9c3f991f7001971a25bf2d04d`](https://github.com/NixOS/nixpkgs/commit/e4504f988cdb70d9c3f991f7001971a25bf2d04d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e4504f988cdb70d9c3f991f7001971a25bf2d04d..pull/575720/head))
Merge: [`7cd3dc81ce47b4607cab9a27a5cef038cb61991a`](https://github.com/NixOS/nixpkgs/commit/7cd3dc81ce47b4607cab9a27a5cef038cb61991a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39212818056/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ha688ykpff9fp33wdyvc83h0shr8lj6m-prometheus-nextcloud-exporter-0.9.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xv8c8fgd6isjq2d3lb811mz95l0hhr0s-prometheus-nextcloud-exporter-0.9.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prometheus-nextcloud-exporter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prometheus-nextcloud-exporter

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- prometheus-nextcloud-exporter
