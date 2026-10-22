From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.pure: 4.19.0 -> 4.19.4
Date: Thu, 22 Oct 2026 06:03:24 +0000
Message-ID: <572298.c6333958291@nixpkgs.nixlore.dev>
In-Reply-To: <572298@nixpkgs.nixlore.dev>
References: <572298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572298#issuecomment-6333958291
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 572298`
Commit: [`9a6c1d4fd4e3c645bedf63bbe79281a297ff7e76`](https://github.com/NixOS/nixpkgs/commit/9a6c1d4fd4e3c645bedf63bbe79281a297ff7e76) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9a6c1d4fd4e3c645bedf63bbe79281a297ff7e76..pull/572298/head))
Merge: [`92cf657ea8980339572e512593a2c723e701f17b`](https://github.com/NixOS/nixpkgs/commit/92cf657ea8980339572e512593a2c723e701f17b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39731164247/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dg72nrl92y0nzb49za0bsh1zdpxr2vwf-fishplugin-pure-4.19.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gk829l4idwmx8biw1rry8aczcxdd2195-fishplugin-pure-4.19.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pjwv2a6wdfzbmaa3bmqfg9nqsb58lh4i-fishplugin-pure-4.19.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fishPlugins.pure

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fishPlugins.pure

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fishPlugins.pure
