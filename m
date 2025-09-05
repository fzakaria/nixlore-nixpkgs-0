From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: 4.2.3 -> 4.3.0
Date: Fri, 05 Sep 2025 20:19:58 +0000
Message-ID: <440500.c3259648992@nixpkgs.nixlore.dev>
In-Reply-To: <440500@nixpkgs.nixlore.dev>
References: <440500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440500#issuecomment-3259648992
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 440500 -a zipline.tests`
Commit: [`ccb4d54897ab5d4940801e35c57b558b8696705d`](https://github.com/NixOS/nixpkgs/commit/ccb4d54897ab5d4940801e35c57b558b8696705d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ccb4d54897ab5d4940801e35c57b558b8696705d..pull/440500/head))
Merge: [`be593455feffc0c7920ea0b9d12361e062f355e0`](https://github.com/NixOS/nixpkgs/commit/be593455feffc0c7920ea0b9d12361e062f355e0)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17503411931

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-440500-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0xy4dd3m81pavgh19ngx971y2vzlgjhz-zipline-4.3.0 \
  /nix/store/gyd5nw5cv4y0a0xi5bx1fbh49jgsqx7l-vm-test-run-zipline
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-440500-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/r9lld27ybp43ddkb7v7xcxwzjcrmnp2v-zipline-4.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- zipline
- zipline.tests.zipline

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zipline

  :grey_question: 1 package not supported by the current system:

- zipline.tests.zipline
