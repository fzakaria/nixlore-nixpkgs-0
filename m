From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmrig: 6.26.0 -> 6.27.0
Date: Tue, 24 Nov 2026 07:17:18 +0000
Message-ID: <591993.c7124824727@nixpkgs.nixlore.dev>
In-Reply-To: <591993@nixpkgs.nixlore.dev>
References: <591993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591993#issuecomment-7124824727
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591993`
Commit: [`f690bd931037793fdebfbecdc169018cab86a1e0`](https://github.com/NixOS/nixpkgs/commit/f690bd931037793fdebfbecdc169018cab86a1e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f690bd931037793fdebfbecdc169018cab86a1e0..pull/591993/head))
Merge: [`81ed687fad9a7e50f61635bcc05ef84a1cbd5f36`](https://github.com/NixOS/nixpkgs/commit/81ed687fad9a7e50f61635bcc05ef84a1cbd5f36)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45345810736/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n23krwh1bmb6mvb32jcgqgfwbigjmrac-xmrig-6.27.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gydcd81z8x3ffa4gfrm67kqkjpvjzm2x-xmrig-6.27.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cmfwymd3y3ygldyab91ib3dahgglz03y-xmrig-6.27.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xmrig

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xmrig

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- xmrig
