From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chuckya: init at 0-unstable-2026-09-25
Date: Wed, 01 Jul 2026 16:34:53 +0000
Message-ID: <530840.c4857742209@nixpkgs.nixlore.dev>
In-Reply-To: <530840@nixpkgs.nixlore.dev>
References: <530840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530840#issuecomment-4857742209
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`963e273`](https://github.com/Defelo/nixpkgs-review-gha/commit/963e273247efe51d5d93875f68fc9a3ec8640666))

Command: `nixpkgs-review pr 530840`
Commit: [`c7958cc14860fd143ce408d5ba83b4f2b9d11fb0`](https://github.com/NixOS/nixpkgs/commit/c7958cc14860fd143ce408d5ba83b4f2b9d11fb0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c7958cc14860fd143ce408d5ba83b4f2b9d11fb0..pull/530840/head))
Merge: [`89fa617c43f8f6ab6f0c9604863af12d6c168491`](https://github.com/NixOS/nixpkgs/commit/89fa617c43f8f6ab6f0c9604863af12d6c168491)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/28532163202/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zl2l28zhx8j9bd5p92waiivzc649ckwr-chuckya-0-unstable-2026-06-27 \
  /nix/store/nvdhfl59p8q2yr2jgwljg6yylsw92cwd-mastodon-4.6.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7gfv6md28gbhr1d93alzvkfnvk5nd03s-mastodon-4.6.2 \
  /nix/store/hj9vjjhnc8iayvxjyq102vxnfgk4gaqf-chuckya-0-unstable-2026-06-27
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- chuckya
- mastodon

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- chuckya
- mastodon
