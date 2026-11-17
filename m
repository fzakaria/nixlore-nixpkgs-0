From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozjpeg: fix static builds
Date: Tue, 17 Nov 2026 14:05:24 +0000
Message-ID: <589349.c6950328860@nixpkgs.nixlore.dev>
In-Reply-To: <589349@nixpkgs.nixlore.dev>
References: <589349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589349#issuecomment-6950328860
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 589349 -p pkgsStatic.mozjpeg`
Commit: [`0311454170932dd4e249a643f0592d0c926816ed`](https://github.com/NixOS/nixpkgs/commit/0311454170932dd4e249a643f0592d0c926816ed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0311454170932dd4e249a643f0592d0c926816ed..pull/589349/head))
Merge: [`5448e43c883ed7cdd168c5df74a47c34d66018f1`](https://github.com/NixOS/nixpkgs/commit/5448e43c883ed7cdd168c5df74a47c34d66018f1)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/44097859918/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/9r4lamkcsjdd8lm3w3q1131j4q2k53bg-mozjpeg-static-x86_64-unknown-linux-musl-4.1.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/40w7hksvavcb0s5h9x5cvwqv57p255dq-mozjpeg-static-aarch64-unknown-linux-musl-4.1.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pkgsStatic.mozjpeg

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pkgsStatic.mozjpeg
