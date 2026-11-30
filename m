From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: 3.4.8 -> 3.4.9
Date: Mon, 30 Nov 2026 09:06:56 +0000
Message-ID: <595413.c7273760541@nixpkgs.nixlore.dev>
In-Reply-To: <595413@nixpkgs.nixlore.dev>
References: <595413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595413#issuecomment-7273760541
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595413`
Commit: [`baa7a46a7e4d7640f877c04cac14703b234b8519`](https://github.com/NixOS/nixpkgs/commit/baa7a46a7e4d7640f877c04cac14703b234b8519) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/baa7a46a7e4d7640f877c04cac14703b234b8519..pull/595413/head))
Merge: [`27628ccb88c5ccda901809e58afa7dfb62fd7423`](https://github.com/NixOS/nixpkgs/commit/27628ccb88c5ccda901809e58afa7dfb62fd7423)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46385385608/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/arw4cmgjpy57y8r49b5izsg1sr0fygwl-haproxy-3.4.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/07adygaayx9a0bp7c242d4jmcpbjllnq-haproxy-3.4.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yicq1cw3q4xinm4vs965gyikjczi4fx7-haproxy-3.4.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- haproxy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- haproxy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- haproxy
