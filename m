From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3Packages.smpclient: set `__darwinAllowLocalNetworking` to true
Date: Tue, 09 Jun 2026 13:26:32 +0000
Message-ID: <529706.c4660201516@nixpkgs.nixlore.dev>
In-Reply-To: <529706@nixpkgs.nixlore.dev>
References: <529706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529706#issuecomment-4660201516
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c0eee72`](https://github.com/Defelo/nixpkgs-review-gha/commit/c0eee721f8fe0d42d8c4b6b2c358ade168f0c250))

Command: `nixpkgs-review pr 529706`
Commit: [`7d1948826aed97b3de420754ab85b3fafb0242b6`](https://github.com/NixOS/nixpkgs/commit/7d1948826aed97b3de420754ab85b3fafb0242b6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7d1948826aed97b3de420754ab85b3fafb0242b6..pull/529706/head))
Merge: [`bf2c62b51e97045e0415d90517a2bb8e1c5ff334`](https://github.com/NixOS/nixpkgs/commit/bf2c62b51e97045e0415d90517a2bb8e1c5ff334)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/27208992202

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fbjj1mhxxi4pr4c70swl2nbnass0w02x-esphome-2026.5.1 \
  /nix/store/0qjdsc88a0b0r83rqv8h2z6r73m16q18-smpmgr-0.18.0 \
  /nix/store/rslxhyb2y6qh0nsw0a70d9309w51mfy4-esphome-2026.5.1-dist \
  /nix/store/7mfxc81an8gd539ipaw7894majkk9xd1-smpmgr-0.18.0-dist \
  /nix/store/9mgywv0a0an93vh6q8brlk60jans6mpb-python3.14-smpclient-7.0.1 \
  /nix/store/414a06s3qrvnaaxszwzhf575ii23cga3-python3.14-smpclient-7.0.1-dist \
  /nix/store/8bp0wr0jzj4yxjkb4i4fb8ibzbhrbdld-python3.13-smpclient-7.0.1 \
  /nix/store/h78a29l0w3b3szvbb1amk5zvp5ymzddr-python3.13-smpclient-7.0.1-dist
```
---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- esphome
- python313Packages.smpclient
- python314Packages.smpclient
- smpmgr
