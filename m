From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rimsort: 1.0.76 -> 1.14.1, remove weirdrock from maintainers
Date: Thu, 18 Jun 2026 21:48:16 +0000
Message-ID: <528328.c4746393466@nixpkgs.nixlore.dev>
In-Reply-To: <528328@nixpkgs.nixlore.dev>
References: <528328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528328#issuecomment-4746393466
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`844ab1c`](https://github.com/Defelo/nixpkgs-review-gha/commit/844ab1c54c7b3c8d96fcf2c4c82185e2f2634d98))

Command: `nixpkgs-review pr 528328`
Commit: [`deb7ccb3f7f372fbe7d964b60145d8b69aca8d35`](https://github.com/NixOS/nixpkgs/commit/deb7ccb3f7f372fbe7d964b60145d8b69aca8d35) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/deb7ccb3f7f372fbe7d964b60145d8b69aca8d35..pull/528328/head))
Merge: [`805c3aa2f177e1c05fd80ea2d47de070cd0f9b7e`](https://github.com/NixOS/nixpkgs/commit/805c3aa2f177e1c05fd80ea2d47de070cd0f9b7e)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/27791271744/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/j24nnjga24ivslrh8j7fq34pb8pyzv29-rimsort-1.4.2 \
  /nix/store/62a47kbq3y2spkgiz58p4fdqidnn7g36-python3.14-steamworkspy-1.5.6-unstable-2026-06-18 \
  /nix/store/r32y08v9p74ylhb8am1pvgx92vkxhrjx-python3.13-steamworkspy-1.5.6-unstable-2026-06-18-dist \
  /nix/store/9hm14s8brs0kq1vk5332hnfnja6fywp5-python3.13-steamworkspy-1.5.6-unstable-2026-06-18 \
  /nix/store/a4gjcglf576zdp4nkql19vbnxs02kiic-python3.14-steamworkspy-1.5.6-unstable-2026-06-18-dist
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- python313Packages.steamworkspy
- python314Packages.steamworkspy
- rimsort

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
