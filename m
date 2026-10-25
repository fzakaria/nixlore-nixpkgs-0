From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-ngx: disable failing test
Date: Sun, 25 Oct 2026 23:30:21 +0000
Message-ID: <578957.c6404906529@nixpkgs.nixlore.dev>
In-Reply-To: <578957@nixpkgs.nixlore.dev>
References: <578957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578957#issuecomment-6404906529
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`188f101`](https://github.com/Defelo/nixpkgs-review-gha/commit/188f101b7b9390c21142c4e0dca1894707391690))

Command: `nixpkgs-review pr 578957`
Commit: [`bc33dfa425cf8e8a6bfb2998893b208b4b2664ea`](https://github.com/NixOS/nixpkgs/commit/bc33dfa425cf8e8a6bfb2998893b208b4b2664ea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bc33dfa425cf8e8a6bfb2998893b208b4b2664ea..pull/578957/head))
Merge: [`ae208e5ba243ddf4020a1e00d0d530730332a786`](https://github.com/NixOS/nixpkgs/commit/ae208e5ba243ddf4020a1e00d0d530730332a786)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/40227254134/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/s9qw9xfx75qyw5j89v2lkxmhrawhahff-paperless-ngx-3.3.4 \
  /nix/store/64717hl282lgsx6ln4qxlqb40k51fkis-paperless-ngx-3.3.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/lqq9jwwbxzny798njmd3h86ylrs0c66c-paperless-ngx-3.3.4 \
  /nix/store/h2v6h9ig40c62w5cf9q67dby5jj25mdd-paperless-ngx-3.3.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/ps7ldh7c2ggq2l0rcjhljya6wdavdr5w-paperless-ngx-3.3.4 \
  /nix/store/7gmfv9snfxba7qxshdgi915v73s9l6gs-paperless-ngx-3.3.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- paperless-ngx

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- paperless-ngx

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- paperless-ngx
