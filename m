From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] updatecli: 0.123.0 -> 0.125.0
Date: Sun, 29 Nov 2026 01:13:32 +0000
Message-ID: <594607.c7248643380@nixpkgs.nixlore.dev>
In-Reply-To: <594607@nixpkgs.nixlore.dev>
References: <594607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594607#issuecomment-7248643380
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594607`
Commit: [`ada2066b0ab36de45f0d6b090c9b97a5b6e6391a`](https://github.com/NixOS/nixpkgs/commit/ada2066b0ab36de45f0d6b090c9b97a5b6e6391a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ada2066b0ab36de45f0d6b090c9b97a5b6e6391a..pull/594607/head))
Merge: [`d0942a6c9e72ca21e19d0f4176b97ae7763f59ca`](https://github.com/NixOS/nixpkgs/commit/d0942a6c9e72ca21e19d0f4176b97ae7763f59ca)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46208719405/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x1jn6cqbjbc8rjc3wg09ix6spxgc87p5-updatecli-0.125.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6g3rg8frgzbsd5k3alpwdb8xwd7izkgw-updatecli-0.125.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/grzc601shpkp886v6742n7ggzgn6xl15-updatecli-0.125.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- updatecli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- updatecli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- updatecli
