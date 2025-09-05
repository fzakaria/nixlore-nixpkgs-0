From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monocle: 0.8.0 -> 0.9.0
Date: Fri, 05 Sep 2025 07:18:05 +0000
Message-ID: <440336.c3257331911@nixpkgs.nixlore.dev>
In-Reply-To: <440336@nixpkgs.nixlore.dev>
References: <440336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440336#issuecomment-3257331911
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 440336`
Commit: [`0f997b6dfccbc5b1b1ea50c658fe07664fc3990e`](https://github.com/NixOS/nixpkgs/commit/0f997b6dfccbc5b1b1ea50c658fe07664fc3990e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0f997b6dfccbc5b1b1ea50c658fe07664fc3990e..pull/440336/head))
Merge: [`6a8771cb5e3bbf652526f696cd49ec2dc81f58fa`](https://github.com/NixOS/nixpkgs/commit/6a8771cb5e3bbf652526f696cd49ec2dc81f58fa)

Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/17486106234

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-440336-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/dq839g336830125h37b9b9vnkgx0l62f-monocle-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-440336-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/w733jr7q394cr5y9mifk6i7p9vwgi2ii-monocle-0.9.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-440336-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/5vf3933rgky7p8afaqgmz8py82k602wl-monocle-0.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- monocle

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- monocle

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- monocle

---

Error logs: `x86_64-darwin`

monocle
<pre>test datasets::as2org::tests::test_creating_db ... ok
test datasets::as2org::tests::test_search ... FAILED

failures:

---- datasets::as2org::tests::test_search stdout ----

thread &#x27;datasets::as2org::tests::test_search&#x27; panicked at src/datasets/as2org.rs:536:9:
assertion `left == right` failed
  left: 0
 right: 400644
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    datasets::as2org::tests::test_search

test result: FAILED. 4 passed; 1 failed; 0 ignored; 0 measured; 8 filtered out; finished in 0.03s

error: test failed, to rerun pass `--lib`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- monocle
