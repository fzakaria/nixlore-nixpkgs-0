From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garnet: 2.1.8 -> 2.2.4
Date: Mon, 26 Oct 2026 04:35:42 +0000
Message-ID: <573879.c6408326138@nixpkgs.nixlore.dev>
In-Reply-To: <573879@nixpkgs.nixlore.dev>
References: <573879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573879#issuecomment-6408326138
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 573879`
Commit: [`12e17ab7c54233031abcfe8929acb9f9fb8d58d3`](https://github.com/NixOS/nixpkgs/commit/12e17ab7c54233031abcfe8929acb9f9fb8d58d3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/12e17ab7c54233031abcfe8929acb9f9fb8d58d3..pull/573879/head))
Merge: [`f94b17f60498e8706b996a01816ad44c60483d02`](https://github.com/NixOS/nixpkgs/commit/f94b17f60498e8706b996a01816ad44c60483d02)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40269044583/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pfikpmc8r7kmis7394msv664w6rw99g3-garnet-2.2.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/04swm42an56l5nww301fmq602njvfhqk-garnet-2.2.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- garnet

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- garnet

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- garnet
