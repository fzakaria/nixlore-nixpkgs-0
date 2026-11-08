From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry-fetcher: fix macOS sandbox builds
Date: Sun, 08 Nov 2026 19:29:09 +0000
Message-ID: <585025.c6726048229@nixpkgs.nixlore.dev>
In-Reply-To: <585025@nixpkgs.nixlore.dev>
References: <585025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585025#issuecomment-6726048229
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 585025 -p prettier.offlineCache`
Commit: [`e4adf11a32b237be779e3051b6865af5cfbf2efe`](https://github.com/NixOS/nixpkgs/commit/e4adf11a32b237be779e3051b6865af5cfbf2efe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e4adf11a32b237be779e3051b6865af5cfbf2efe..pull/585025/head))
Merge: [`976fcd00daeb9d75fb5631053dad47b829f5c105`](https://github.com/NixOS/nixpkgs/commit/976fcd00daeb9d75fb5631053dad47b829f5c105)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/42514884534/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/wma30hi06xi5637vj8jb11m4smvwp34p-offline
```
---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- prettier.offlineCache
