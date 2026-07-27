From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: 0.55.5 -> 0.56.0
Date: Mon, 27 Jul 2026 07:15:19 +0000
Message-ID: <546161.c5088389591@nixpkgs.nixlore.dev>
In-Reply-To: <546161@nixpkgs.nixlore.dev>
References: <546161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546161#issuecomment-5088389591
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 546161`
Commit: [`9287501fc8ada47766e3ffdf0b5703a96489f993`](https://github.com/NixOS/nixpkgs/commit/9287501fc8ada47766e3ffdf0b5703a96489f993) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9287501fc8ada47766e3ffdf0b5703a96489f993..pull/546161/head))
Merge: [`e3f6b2890007d6622cae55f6dc4d20b0eb7063fd`](https://github.com/NixOS/nixpkgs/commit/e3f6b2890007d6622cae55f6dc4d20b0eb7063fd)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/30244868162/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/iqd68gp5jpp0njq2h0sqir00qixdldk8-anytype-0.56.0 \
  /nix/store/0wvpclx5fps4kl8zgl3hz4d9izhf6ny9-anytype-heart-0.50.17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/54zqbsrbn954k6m7n19iqy9qckx0apgy-anytype-heart-0.50.17 \
  /nix/store/ql3a5z4xy5vdy6nyngvscw5rd11zz5pd-anytype-0.56.0
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- anytype
- anytype-heart

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- anytype
- anytype-heart

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
