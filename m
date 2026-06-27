From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-smarttub: 0.0.47 -> 0.0.48
Date: Sat, 27 Jun 2026 06:16:58 +0000
Message-ID: <535919.c4815579540@nixpkgs.nixlore.dev>
In-Reply-To: <535919@nixpkgs.nixlore.dev>
References: <535919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535919#issuecomment-4815579540
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 535919`
Commit: [`6ba6b67a9c491b82ab4d9468e36840b9163270d3`](https://github.com/NixOS/nixpkgs/commit/6ba6b67a9c491b82ab4d9468e36840b9163270d3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6ba6b67a9c491b82ab4d9468e36840b9163270d3..pull/535919/head))
Merge: [`8f2bee6cb0190db168e6fd292e8f88ab2ab04446`](https://github.com/NixOS/nixpkgs/commit/8f2bee6cb0190db168e6fd292e8f88ab2ab04446)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28280799663/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/rida0z6007w5q8vdykzj81s6lj13wj5l-python3.14-python-smarttub-0.0.48-dist \
  /nix/store/mka82xg126g8jvjsawm69jmgzpxyyh35-homeassistant-test-smarttub-2026.6.4 \
  /nix/store/k8cms51navds5bxwcgcq3n326dc0n9qw-python3.13-python-smarttub-0.0.48 \
  /nix/store/21sm7jc9a3y8dq6bldp07pq4c2xqxnfy-python3.13-python-smarttub-0.0.48-dist \
  /nix/store/kb50z9nz7533i05vaj8c5djav5vff3b9-python3.14-python-smarttub-0.0.48
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/1jix88dvgcjbm6slnh2mym771ynlnmch-homeassistant-test-smarttub-2026.6.4 \
  /nix/store/5kma0c2awbx8dd2m92cvb9y97i9zsdwx-python3.14-python-smarttub-0.0.48 \
  /nix/store/ma58jzhqigacs69pfhmpmfcqgxdfx9xy-python3.13-python-smarttub-0.0.48-dist \
  /nix/store/q84vfq7cvk2jdd9mdx0ppjmyhkf7mnps-python3.13-python-smarttub-0.0.48 \
  /nix/store/fm7m0is15jw46g1jflm28x59rk2slk6m-python3.14-python-smarttub-0.0.48-dist
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- python313Packages.python-smarttub
- python314Packages.python-smarttub
- tests.home-assistant-components.smarttub

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- python313Packages.python-smarttub
- python314Packages.python-smarttub
- tests.home-assistant-components.smarttub

---
### `x86_64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- python313Packages.python-smarttub
- python314Packages.python-smarttub

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- python313Packages.python-smarttub
- python314Packages.python-smarttub
