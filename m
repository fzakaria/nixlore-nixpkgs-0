From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zbus-xmlgen: 5.4.1 -> 6.0.2
Date: Sun, 25 Oct 2026 02:45:05 +0000
Message-ID: <576830.c6392600650@nixpkgs.nixlore.dev>
In-Reply-To: <576830@nixpkgs.nixlore.dev>
References: <576830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576830#issuecomment-6392600650
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576830`
Commit: [`770bac89e52f59ca35d9b017291ef01d8c3ae24d`](https://github.com/NixOS/nixpkgs/commit/770bac89e52f59ca35d9b017291ef01d8c3ae24d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/770bac89e52f59ca35d9b017291ef01d8c3ae24d..pull/576830/head))
Merge: [`fbff6768a9c68c7278cc57587d15c421e2059eab`](https://github.com/NixOS/nixpkgs/commit/fbff6768a9c68c7278cc57587d15c421e2059eab)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40155283328/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i45wjlpsdk9n9hx3ll5xzhnxsx5al7p6-zbus_xmlgen-6.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dl00gmany1jmimh0gpdgfsm79v30izvc-zbus_xmlgen-6.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qdz4a82vgbs1fnmm8mm2n923bq9si8jy-zbus_xmlgen-6.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zbus-xmlgen

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zbus-xmlgen

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zbus-xmlgen
