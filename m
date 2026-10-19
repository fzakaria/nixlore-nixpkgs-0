From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nuklear: init at 4.13.3
Date: Mon, 19 Oct 2026 06:54:48 +0000
Message-ID: <575813.c6261515741@nixpkgs.nixlore.dev>
In-Reply-To: <575813@nixpkgs.nixlore.dev>
References: <575813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575813#issuecomment-6261515741
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575813`
Commit: [`0f9de446cb532540e43ce06ffa4c660a490ab097`](https://github.com/NixOS/nixpkgs/commit/0f9de446cb532540e43ce06ffa4c660a490ab097) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0f9de446cb532540e43ce06ffa4c660a490ab097..pull/575813/head))
Merge: [`c8b3b7dd15bbd72289c6f7f6994ba6eec4896fce`](https://github.com/NixOS/nixpkgs/commit/c8b3b7dd15bbd72289c6f7f6994ba6eec4896fce)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39212289849/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pwnij1cr2q75mhy0ajyjf6m6q8rf1wg9-nuklear-4.13.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lz83a9in9723cx181vil0r25aa77r6h4-nuklear-4.13.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ixwd199kd1nwlb4wmdw08p7j8wpf1n3r-nuklear-4.13.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nuklear

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nuklear

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nuklear
