From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.conan-cli: fix darwin build
Date: Mon, 24 Nov 2025 14:55:58 +0000
Message-ID: <464595.c3571200070@nixpkgs.nixlore.dev>
In-Reply-To: <464595@nixpkgs.nixlore.dev>
References: <464595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464595#issuecomment-3571200070
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464595`
Commit: [`06119b92cebdec037406e221cdaddb913f746eb3`](https://github.com/NixOS/nixpkgs/commit/06119b92cebdec037406e221cdaddb913f746eb3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/06119b92cebdec037406e221cdaddb913f746eb3..pull/464595/head))
Merge: [`75c7472c326b53c8d65e08c447e374bbef240149`](https://github.com/NixOS/nixpkgs/commit/75c7472c326b53c8d65e08c447e374bbef240149)

Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/19638279267

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464595-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/5zisfiyjakmd7mfmbf7xckj10vkxmz7n-ocaml5.3.0-conan-cli-0.0.6
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464595-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/122wzxhgqgif1dc58xgppw2qkhswwysw-ocaml5.3.0-conan-cli-0.0.6
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ocamlPackages.conan-cli

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ocamlPackages.conan-cli
