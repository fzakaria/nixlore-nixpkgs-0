From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaugePlugins.js: 5.0.6 -> 5.0.8
Date: Sun, 25 Oct 2026 12:30:55 +0000
Message-ID: <535010.c6397661636@nixpkgs.nixlore.dev>
In-Reply-To: <535010@nixpkgs.nixlore.dev>
References: <535010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535010#issuecomment-6397661636
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 535010`
Commit: [`76e2b110220b1743db8ebf9f73817446eac456ae`](https://github.com/NixOS/nixpkgs/commit/76e2b110220b1743db8ebf9f73817446eac456ae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/76e2b110220b1743db8ebf9f73817446eac456ae..pull/535010/head))
Merge: [`f7d2cfc31945b291bd56fc4f20e961a06bf549cd`](https://github.com/NixOS/nixpkgs/commit/f7d2cfc31945b291bd56fc4f20e961a06bf549cd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40193146688/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9pfcddapgyfrqjwbqdznzbjf2s1afzj0-gauge-plugin-js-5.0.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m9zza2aq3km2b9xh5r5jbsyg16630ciw-gauge-plugin-js-5.0.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3xw13smnyb4riyh4ip2jw5ncp1n6pxjq-gauge-plugin-js-5.0.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gaugePlugins.js

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gaugePlugins.js

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gaugePlugins.js
