From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bear: 4.2.3 -> 4.2.4
Date: Tue, 03 Nov 2026 06:09:26 +0000
Message-ID: <582277.c6596773627@nixpkgs.nixlore.dev>
In-Reply-To: <582277@nixpkgs.nixlore.dev>
References: <582277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582277#issuecomment-6596773627
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582277`
Commit: [`566f85416b882708a1d50714d1d521dfc1b7f9fb`](https://github.com/NixOS/nixpkgs/commit/566f85416b882708a1d50714d1d521dfc1b7f9fb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/566f85416b882708a1d50714d1d521dfc1b7f9fb..pull/582277/head))
Merge: [`03d9fcd2e939fc332b8d7a8be25fa6920337f67e`](https://github.com/NixOS/nixpkgs/commit/03d9fcd2e939fc332b8d7a8be25fa6920337f67e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41586029013/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hagbaz9ap7r0svcb6d4kb7j6b7h93ngx-bear-4.2.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1anm3xnn0mvlnw7ivlw9664xs77gmh8y-bear-4.2.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rrp9w9pj28iyl0hlfghbpbnxdlx8izsk-bear-4.2.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bear

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bear

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bear
