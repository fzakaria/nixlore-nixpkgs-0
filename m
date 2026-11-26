From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_5: 3.5.35 -> 3.5.36
Date: Thu, 26 Nov 2026 01:45:46 +0000
Message-ID: <593291.c7180101678@nixpkgs.nixlore.dev>
In-Reply-To: <593291@nixpkgs.nixlore.dev>
References: <593291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593291#issuecomment-7180101678
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593291`
Commit: [`911f68f035dd1a8950751bdbdd0f0cfa28624c60`](https://github.com/NixOS/nixpkgs/commit/911f68f035dd1a8950751bdbdd0f0cfa28624c60) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/911f68f035dd1a8950751bdbdd0f0cfa28624c60..pull/593291/head))
Merge: [`0c852002b0d3e56489c44c1c95c02237ac473719`](https://github.com/NixOS/nixpkgs/commit/0c852002b0d3e56489c44c1c95c02237ac473719)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45736231698/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dp50hq7n6r6gly6rnsmjlydsnddh2klr-etcd-3.5.36
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/274s1qljahl23bqc5b38my6bb7cnhax9-etcd-3.5.36
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bmxsrz07160glzn38mxiwl8vbbyzzvk7-etcd-3.5.36
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- etcd_3_5

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- etcd_3_5

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- etcd_3_5
