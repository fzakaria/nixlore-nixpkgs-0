From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: 2.25.0 -> 2.27.0
Date: Sun, 25 Oct 2026 09:30:21 +0000
Message-ID: <578130.c6395968594@nixpkgs.nixlore.dev>
In-Reply-To: <578130@nixpkgs.nixlore.dev>
References: <578130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578130#issuecomment-6395968594
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578130`
Commit: [`3ba58e8c45f0deff3825439249e394981162c9fb`](https://github.com/NixOS/nixpkgs/commit/3ba58e8c45f0deff3825439249e394981162c9fb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3ba58e8c45f0deff3825439249e394981162c9fb..pull/578130/head))
Merge: [`b1d5e6c221d5bf902ab4b0493dd65ea1ea766eb4`](https://github.com/NixOS/nixpkgs/commit/b1d5e6c221d5bf902ab4b0493dd65ea1ea766eb4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40180324357/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6r91hqzhd7mldgn6qwak8n7vmyz2kwba-teams-for-linux-2.27.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- teams-for-linux

---
### `aarch64-linux`

  :x: 1 package failed to build:

- teams-for-linux

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- teams-for-linux
