From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: 2.51.1 -> 2.52.0
Date: Fri, 05 Sep 2025 22:06:47 +0000
Message-ID: <440528.c3259876175@nixpkgs.nixlore.dev>
In-Reply-To: <440528@nixpkgs.nixlore.dev>
References: <440528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440528#issuecomment-3259876175
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 440528`
Commit: [`6da37f93bc92bed77f1a3fc1e72f2de7d399ffb7`](https://github.com/NixOS/nixpkgs/commit/6da37f93bc92bed77f1a3fc1e72f2de7d399ffb7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6da37f93bc92bed77f1a3fc1e72f2de7d399ffb7..pull/440528/head))
Merge: [`8b6fe9143488b70de052b81f3f2f8a7a0eb6e70d`](https://github.com/NixOS/nixpkgs/commit/8b6fe9143488b70de052b81f3f2f8a7a0eb6e70d)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17505274982

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-440528-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jnh65k30x826cv9pz4x6fr02rdx1ayvz-fastfetch-2.52.0 \
  /nix/store/a9dhajh18vp3mbckrf9426946hfkwpya-fastfetch-2.52.0-man \
  /nix/store/p9753gxx3bahn6sl1cmfiiajrcqfzc13-fastfetch-2.52.0 \
  /nix/store/4ldc24ng0zjm0s0ml5a4hymmk6fdzan0-fastfetch-2.52.0-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-440528-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6zx2lwrzv49295ddqyd7r04fzl0jd6wk-fastfetch-2.52.0 \
  /nix/store/vhx6scixd7vqmisrdgk4f36qsf583lsl-fastfetch-2.52.0-man \
  /nix/store/0w690xlvjpy24g3jhqcp0ka6jhl8g2bp-fastfetch-2.52.0 \
  /nix/store/lljs891nzvnm99vha2qpf444s894y338-fastfetch-2.52.0-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-440528-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lipvq1kvpsn5i6w92h292vj48xrsdaq4-fastfetch-2.52.0 \
  /nix/store/5bxf4s6zcld1dlnwkjrarcnp4s9iwhqx-fastfetch-2.52.0-man \
  /nix/store/fygw4w7wz9rbv42af7xrgwq0f96sq10j-fastfetch-2.52.0 \
  /nix/store/hmwricw0n585iq8glxfyyqhlxi32nls7-fastfetch-2.52.0-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-440528-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/crr58fn061yxczdf0wx1rvawlfwsbrnd-fastfetch-2.52.0 \
  /nix/store/rc95k7llvv1lp9d8fygkl9kbcmz04kn9-fastfetch-2.52.0-man \
  /nix/store/p68zfc5mid1hmz46sj9ijwlxw80bp2y4-fastfetch-2.52.0 \
  /nix/store/fzw6lk17zayz5gvm2phmpylyihhhib44-fastfetch-2.52.0-man
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man
