From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-weather: remove unused cargoExtraArgs, enable structuredAttrs
Date: Tue, 03 Nov 2026 15:54:55 +0000
Message-ID: <582582.c6608604609@nixpkgs.nixlore.dev>
In-Reply-To: <582582@nixpkgs.nixlore.dev>
References: <582582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582582#issuecomment-6608604609
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b97195b`](https://github.com/Defelo/nixpkgs-review-gha/commit/b97195bc0662f940a3114d15a5f177bbe093cc0e))

Command: `nixpkgs-review pr 582582`
Commit: [`2e0d1ff2079669cb3aca790b9143af8cf328eedd`](https://github.com/NixOS/nixpkgs/commit/2e0d1ff2079669cb3aca790b9143af8cf328eedd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2e0d1ff2079669cb3aca790b9143af8cf328eedd..pull/582582/head))
Merge: [`e1023b508ddd09bc0a8b2be30ca2a80c3c2372f5`](https://github.com/NixOS/nixpkgs/commit/e1023b508ddd09bc0a8b2be30ca2a80c3c2372f5)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/41667863336/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/4k5wd1mjldafixnmb2aqf3x756h10l1g-nix-weather-0.0.4-man \
  /nix/store/00qczg34rkm5kmmig4ayjh3m4dwmj4pv-nix-weather-0.0.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/h3hzxwaa85i15f22wkpzdcwqma1hw40z-nix-weather-0.0.4-man \
  /nix/store/p3bidpz22nqqv0iiwmb3qmpylp9hp2gr-nix-weather-0.0.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nix-weather

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nix-weather
