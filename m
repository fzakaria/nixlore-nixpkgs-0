From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anytype: 0.54.11 -> 0.55.5
Date: Tue, 09 Jun 2026 10:03:42 +0000
Message-ID: <520906.c4658651442@nixpkgs.nixlore.dev>
In-Reply-To: <520906@nixpkgs.nixlore.dev>
References: <520906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520906#issuecomment-4658651442
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`04076f7`](https://github.com/Defelo/nixpkgs-review-gha/commit/04076f7df04b66831d730e9cb4f24e1664b6cb76))

Command: `nixpkgs-review pr 520906`
Commit: [`2684678b1ebb3f668d32f1c543c4bcd2d52c790e`](https://github.com/NixOS/nixpkgs/commit/2684678b1ebb3f668d32f1c543c4bcd2d52c790e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2684678b1ebb3f668d32f1c543c4bcd2d52c790e..pull/520906/head))
Merge: [`e98153db2838c8e2c6543d82ece85fbca2326d9c`](https://github.com/NixOS/nixpkgs/commit/e98153db2838c8e2c6543d82ece85fbca2326d9c)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/27198287504

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/rwp9b97bgra3fnpx8saa6n129xb6fsf3-anytype-0.55.5 \
  /nix/store/grccykrzjsxis2ixd92889rjl43rqzbj-anytype-heart-0.50.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/gx77vyrgirqdflkskrbxssbkffi09ckd-anytype-heart-0.50.8 \
  /nix/store/cim72bp5xn8dbvs1487pr7clawdw85km-anytype-0.55.5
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
