From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jello-lang: init at 0-unstable-2025-01-07, jellyfish: init at 0-unstable-2024-05-27
Date: Tue, 06 Jan 2026 19:23:53 +0000
Message-ID: <477526.c3716001140@nixpkgs.nixlore.dev>
In-Reply-To: <477526@nixpkgs.nixlore.dev>
References: <477526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477526#issuecomment-3716001140
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477526`
Commit: [`033229ebe3b24a09ecf2f11da5cbd0629d28cf06`](https://github.com/NixOS/nixpkgs/commit/033229ebe3b24a09ecf2f11da5cbd0629d28cf06) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/033229ebe3b24a09ecf2f11da5cbd0629d28cf06..pull/477526/head))
Merge: [`0a7158a9696d42bc157132ded7523669f03dbbf9`](https://github.com/NixOS/nixpkgs/commit/0a7158a9696d42bc157132ded7523669f03dbbf9)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20759314286

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-477526-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fhphlc193s83k9slp7zqlpydamq01djc-jello-lang-0-unstable-2025-01-07 \
  /nix/store/9jp12mi0kr1r4i7cvi37gs1mp5p25zkm-jello-lang-0-unstable-2025-01-07-dist \
  /nix/store/hi3gd8zpq741fzpxpxfdwnsa690gjwmr-jellyfish-0-unstable-2024-05-27 \
  /nix/store/dsnl6ng8yx5w0hbg1n91yb16fk55sgs9-jellyfish-0-unstable-2024-05-27-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-477526-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5hy7chi7mwbkaax352q0yfrlwwjwmjb0-jello-lang-0-unstable-2025-01-07 \
  /nix/store/jhwwck7sl31g1h3krzi58vbkk5fcdgsv-jello-lang-0-unstable-2025-01-07-dist \
  /nix/store/ja3vkq6z0cfg2wkglhfp701hviqx8yz5-jellyfish-0-unstable-2024-05-27 \
  /nix/store/zsxx3pha8f4midam4gakc9iy0a6xd2vc-jellyfish-0-unstable-2024-05-27-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-477526-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1yq1z4q2dzz1qij99zf4szm1nznwhrik-jello-lang-0-unstable-2025-01-07 \
  /nix/store/8qf32shn5knsycxanrwm2qxk9r50z671-jello-lang-0-unstable-2025-01-07-dist \
  /nix/store/s8hl6zp2xa1cy4m0xla3kpcklydx64cj-jellyfish-0-unstable-2024-05-27 \
  /nix/store/l8b6r4ibdmr7ggl7swm65qrc6d9wq2wy-jellyfish-0-unstable-2024-05-27-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- jello-lang
- jello-lang.dist
- jellyfish
- jellyfish.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- jello-lang
- jello-lang.dist
- jellyfish
- jellyfish.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- jello-lang
- jello-lang.dist
- jellyfish
- jellyfish.dist
