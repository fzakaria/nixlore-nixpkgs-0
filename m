From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.{promtheus,-app}: 1.2 -> 1.3
Date: Wed, 10 Dec 2025 13:04:58 +0000
Message-ID: <469177.c3637003972@nixpkgs.nixlore.dev>
In-Reply-To: <469177@nixpkgs.nixlore.dev>
References: <469177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469177#issuecomment-3637003972
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 469177`
Commit: [`8ca02f1a5be82c51a673b47671b31c2ceb5ba65a`](https://github.com/NixOS/nixpkgs/commit/8ca02f1a5be82c51a673b47671b31c2ceb5ba65a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8ca02f1a5be82c51a673b47671b31c2ceb5ba65a..pull/469177/head))
Merge: [`0445025f648013cb02dffe706b467ca22f6e0bea`](https://github.com/NixOS/nixpkgs/commit/0445025f648013cb02dffe706b467ca22f6e0bea)

Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/20099308011

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469177-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/ry5iyfai8ijarirli9a9r3gv89xiikni-ocaml5.3.0-prometheus-app-1.3 \
  /nix/store/l01f0g8aqpwph9si9ch8gks2d1sagbn5-ocaml5.3.0-prometheus-1.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469177-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/35sccrczhr0wy8r9g4ik4jscr9b5fay5-ocaml5.3.0-prometheus-1.3 \
  /nix/store/m71q4ll5wpg3r291f00wmkdcngbp7823-ocaml5.3.0-prometheus-app-1.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469177-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/aiiayl7jd655584byvv3na9w6izgn6h5-ocaml5.3.0-prometheus-1.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469177-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/5kg5a0al2gd890yj4859qp2j5bsykmmw-ocaml5.3.0-prometheus-1.3 \
  /nix/store/3fy1bmaymjd1sfi9w2gbxclvr6ak5cq1-ocaml5.3.0-prometheus-app-1.3
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ocamlPackages.prometheus
- ocamlPackages.prometheus-app

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ocamlPackages.prometheus
- ocamlPackages.prometheus-app

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- ocamlPackages.prometheus-app

  :white_check_mark: 1 package built:

- ocamlPackages.prometheus

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- ocamlPackages.prometheus
- ocamlPackages.prometheus-app
