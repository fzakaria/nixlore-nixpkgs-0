From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfspeedtest: fix build on darwin
Date: Thu, 28 May 2026 12:27:36 +0000
Message-ID: <525193.c4563965937@nixpkgs.nixlore.dev>
In-Reply-To: <525193@nixpkgs.nixlore.dev>
References: <525193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525193#issuecomment-4563965937
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 525193`
Commit: [`bdec0b7d1684ea6b9ff89996dff025c26abe090f`](https://github.com/NixOS/nixpkgs/commit/bdec0b7d1684ea6b9ff89996dff025c26abe090f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bdec0b7d1684ea6b9ff89996dff025c26abe090f..pull/525193/head))
Merge: [`b315db8dc83402647721c401073a4b12fa34adbd`](https://github.com/NixOS/nixpkgs/commit/b315db8dc83402647721c401073a4b12fa34adbd)

Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/26574339970

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-525193-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/l9xnm0j6ixgbf4bwnsb7zygz59brbsic-cfspeedtest-2.2.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-525193-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/07cdbkyfps4895ni3jing17d5r63i6gx-cfspeedtest-2.2.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-525193-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/ly7wr5am22jmfvvjb117nmni9gcag450-cfspeedtest-2.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cfspeedtest

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cfspeedtest

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cfspeedtest
