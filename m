From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-public-proxy: 4.1.2 -> 4.2.0
Date: Thu, 26 Nov 2026 01:46:39 +0000
Message-ID: <593266.c7180118254@nixpkgs.nixlore.dev>
In-Reply-To: <593266@nixpkgs.nixlore.dev>
References: <593266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593266#issuecomment-7180118254
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593266`
Commit: [`4c8674ef854039e4d6cdc80fbe11db2b1b0f7914`](https://github.com/NixOS/nixpkgs/commit/4c8674ef854039e4d6cdc80fbe11db2b1b0f7914) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4c8674ef854039e4d6cdc80fbe11db2b1b0f7914..pull/593266/head))
Merge: [`6fe55b45e021dda0b31f5117b1b1044c1733cbaa`](https://github.com/NixOS/nixpkgs/commit/6fe55b45e021dda0b31f5117b1b1044c1733cbaa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45737455992/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mbjn1s2wdz3hdfwq6rfvjaw616zk2x85-immich-public-proxy-4.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1a1796kqwa715p5a6i4syi1bpfws2gjd-immich-public-proxy-4.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hphvdm6b0a0yk86av6dyys8j4jibnc0p-immich-public-proxy-4.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- immich-public-proxy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- immich-public-proxy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- immich-public-proxy
