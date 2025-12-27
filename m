From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v-analyzer: init at 0.0.6-unstable-2025-12-26
Date: Sat, 27 Dec 2025 08:01:05 +0000
Message-ID: <425973.c3693814910@nixpkgs.nixlore.dev>
In-Reply-To: <425973@nixpkgs.nixlore.dev>
References: <425973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425973#issuecomment-3693814910
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 425973`
Commit: [`47ac0ff6b2afa6027d7d050778dadce16e5334f0`](https://github.com/NixOS/nixpkgs/commit/47ac0ff6b2afa6027d7d050778dadce16e5334f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/47ac0ff6b2afa6027d7d050778dadce16e5334f0..pull/425973/head))
Merge: [`19b3e5f0e19b2c4047ed7c54d7085e7be8617104`](https://github.com/NixOS/nixpkgs/commit/19b3e5f0e19b2c4047ed7c54d7085e7be8617104)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/20536324778

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-425973-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/jdyijz64kykqq59q4a8yn7c7ip4fykfh-v-analyzer-0.0.6-unstable-2025-12-26
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-425973-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/nf8rgm4j6bi9z5kplr08byccw9850mp5-v-analyzer-0.0.6-unstable-2025-12-26
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-425973-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/alrv1r45hhwaq7szi4ydaibl21yw7525-v-analyzer-0.0.6-unstable-2025-12-26
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-425973-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/8r00nb8fsjpihk1jrxfrn02mikjairx7-v-analyzer-0.0.6-unstable-2025-12-26
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- v-analyzer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- v-analyzer

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- v-analyzer

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- v-analyzer
