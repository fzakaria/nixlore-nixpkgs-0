From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] why3find: fix darwin build, modernize
Date: Mon, 24 Nov 2025 15:39:43 +0000
Message-ID: <464602.c3571446308@nixpkgs.nixlore.dev>
In-Reply-To: <464602@nixpkgs.nixlore.dev>
References: <464602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464602#issuecomment-3571446308
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464602`
Commit: [`42deb8e050d4d0f47610af174dac98b25868d224`](https://github.com/NixOS/nixpkgs/commit/42deb8e050d4d0f47610af174dac98b25868d224) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/42deb8e050d4d0f47610af174dac98b25868d224..pull/464602/head))
Merge: [`95f44b0915296457878bc78adbf21794e9434d6e`](https://github.com/NixOS/nixpkgs/commit/95f44b0915296457878bc78adbf21794e9434d6e)

Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/19639561202

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464602-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/w1vl26l05vk9fv0wgr6h0z6z0dk9kbnl-ocaml5.3.0-why3find-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464602-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/4d0s60hs81hjpgcm04g9nypn3bm5z1rq-ocaml5.3.0-why3find-1.2.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464602-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/4ls4hyf3n4h65w0q6wllk0pcqjvq6ly9-ocaml5.3.0-why3find-1.2.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464602-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/8fczmx3x9hlkmwj4m55s18g7zfv88dy6-ocaml5.3.0-why3find-1.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- why3find

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- why3find

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- why3find

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- why3find
