From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.nvm: 2.2.18 -> 3.0.0
Date: Mon, 30 Nov 2026 08:54:42 +0000
Message-ID: <595442.c7273496797@nixpkgs.nixlore.dev>
In-Reply-To: <595442@nixpkgs.nixlore.dev>
References: <595442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595442#issuecomment-7273496797
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595442`
Commit: [`e3efcb5952fb9c2a36101e169ecb2b7cba43d344`](https://github.com/NixOS/nixpkgs/commit/e3efcb5952fb9c2a36101e169ecb2b7cba43d344) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e3efcb5952fb9c2a36101e169ecb2b7cba43d344..pull/595442/head))
Merge: [`768d84c8849f1696f47dbece53cad62e7ffc14c3`](https://github.com/NixOS/nixpkgs/commit/768d84c8849f1696f47dbece53cad62e7ffc14c3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46384635521/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4b6vmc0cnv6snr215dnz6z73pqbwwxlf-fishplugin-nvm-3.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c7a662bk0mr3jc1bg06n3i3b7qabrkf1-fishplugin-nvm-3.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l6a6l02p69pccjd8kwy88vfrqrpws72k-fishplugin-nvm-3.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fishPlugins.nvm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fishPlugins.nvm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fishPlugins.nvm
