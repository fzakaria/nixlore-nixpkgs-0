From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruijn: 0-unstable-2025-09-02 -> 0-unstable-2025-09-24
Date: Fri, 26 Sep 2025 18:28:06 +0000
Message-ID: <446418.c3339955252@nixpkgs.nixlore.dev>
In-Reply-To: <446418@nixpkgs.nixlore.dev>
References: <446418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446418#issuecomment-3339955252
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 446418`
Commit: [`994e0f78b5ddd8ea50cf75c63801261b9f2f8530`](https://github.com/NixOS/nixpkgs/commit/994e0f78b5ddd8ea50cf75c63801261b9f2f8530) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/994e0f78b5ddd8ea50cf75c63801261b9f2f8530..pull/446418/head))
Merge: [`dc23d20bf6651188b19c6a70437341518b1ca739`](https://github.com/NixOS/nixpkgs/commit/dc23d20bf6651188b19c6a70437341518b1ca739)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18045615406

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-446418-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9jf05q0giaaq6iwdir6xazi63v2kbizn-bruijn-0-unstable-2025-09-24 \
  /nix/store/b7q4sbcrlbfvflk3wqp91n4i3hrl8phz-bruijn-0-unstable-2025-09-24-data
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-446418-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kzg3dqfbas0hanqg9mj01jd4a4nhyi41-bruijn-0-unstable-2025-09-24 \
  /nix/store/2rfr3jgnbj4nxnmgp993rzy0xay0k2fi-bruijn-0-unstable-2025-09-24-data
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-446418-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pjp3gfmayjgdq252zqbn7xg0sd3i86hm-bruijn-0-unstable-2025-09-24 \
  /nix/store/9iw51wr6wn87sv9gzzia0a1wxlk5pcp0-bruijn-0-unstable-2025-09-24-data
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-446418-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wpkaqadrnv5jqgvxy8viz4bvzcxidbpb-bruijn-0-unstable-2025-09-24 \
  /nix/store/ri9zmjjiwwyjs71r17h68rmjj7ybnvwf-bruijn-0-unstable-2025-09-24-data
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- bruijn
- bruijn.data

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- bruijn
- bruijn.data

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- bruijn
- bruijn.data

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- bruijn
- bruijn.data
