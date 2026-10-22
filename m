From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kener: 4.1.4 -> 4.1.7
Date: Thu, 22 Oct 2026 17:32:59 +0000
Message-ID: <563943.c6347098514@nixpkgs.nixlore.dev>
In-Reply-To: <563943@nixpkgs.nixlore.dev>
References: <563943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563943#issuecomment-6347098514
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 563943`
Commit: [`fdbc45f3833860b47b1987635e4519a6cdaadb1f`](https://github.com/NixOS/nixpkgs/commit/fdbc45f3833860b47b1987635e4519a6cdaadb1f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fdbc45f3833860b47b1987635e4519a6cdaadb1f..pull/563943/head))
Merge: [`f128f9af00676cf3b3c3a92820c499ba58cec3ac`](https://github.com/NixOS/nixpkgs/commit/f128f9af00676cf3b3c3a92820c499ba58cec3ac)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39808578381/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1i89782d0qackljny5ialyhcckpwxd9b-kener-4.1.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cdd7qk35k8g73mapvfdmxb2dihiri114-kener-4.1.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xvid74zcrmqlmgfzfr89ggphjrs88ad2-kener-4.1.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kener

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kener

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kener
