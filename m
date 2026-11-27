From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cf: 1.0.0-beta.32 -> 1.0.0-rc.6
Date: Fri, 27 Nov 2026 05:39:19 +0000
Message-ID: <593473.c7210821683@nixpkgs.nixlore.dev>
In-Reply-To: <593473@nixpkgs.nixlore.dev>
References: <593473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593473#issuecomment-7210821683
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593473`
Commit: [`87102a66cde78fffabb2ba3f62157ce196c75c6e`](https://github.com/NixOS/nixpkgs/commit/87102a66cde78fffabb2ba3f62157ce196c75c6e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/87102a66cde78fffabb2ba3f62157ce196c75c6e..pull/593473/head))
Merge: [`cb31b4120abfeb88a0215b8ff48abbe7bd0a5864`](https://github.com/NixOS/nixpkgs/commit/cb31b4120abfeb88a0215b8ff48abbe7bd0a5864)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45946631329/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iz699fz2gsiy6b6dyazz9g2rgs5lr96s-cf-1.0.0-rc.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8rviqjrj3ahapnixs8vj2da045r0d6nf-cf-1.0.0-rc.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2zjrpgrwszvc108bi21lx1yw9iqxs7gn-cf-1.0.0-rc.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cf

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cf

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cf
