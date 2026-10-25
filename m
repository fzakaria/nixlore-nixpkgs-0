From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-elasticsearch-exporter: 1.10.0 -> 1.11.0
Date: Sun, 25 Oct 2026 04:00:57 +0000
Message-ID: <541296.c6393214481@nixpkgs.nixlore.dev>
In-Reply-To: <541296@nixpkgs.nixlore.dev>
References: <541296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541296#issuecomment-6393214481
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 541296 --eval local`
Commit: [`5fbe7f993fb62ff8cf170659efb60da033481c8d`](https://github.com/NixOS/nixpkgs/commit/5fbe7f993fb62ff8cf170659efb60da033481c8d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5fbe7f993fb62ff8cf170659efb60da033481c8d..pull/541296/head))
Merge: [`2288969dd21f6d00415e566843541d83819f53a6`](https://github.com/NixOS/nixpkgs/commit/2288969dd21f6d00415e566843541d83819f53a6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40159016980/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mvwh63m03vnzawczfdpp6yn1vbnjadf1-elasticsearch_exporter-1.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r1n8ikfj1hj17zwknlgfxmk30gcz2hga-elasticsearch_exporter-1.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prometheus-elasticsearch-exporter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prometheus-elasticsearch-exporter

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- prometheus-elasticsearch-exporter
