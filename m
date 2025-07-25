From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.12.4 -> 0.12.5
Date: Fri, 25 Jul 2025 12:32:54 +0000
Message-ID: <428276.c3117614270@nixpkgs.nixlore.dev>
In-Reply-To: <428276@nixpkgs.nixlore.dev>
References: <428276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428276#issuecomment-3117614270
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428276 --package ruff --package python313Packages.ruff --package python312Packages.ruff`
Commit: `4bb25848a089a3cd0288ca35b44f802fd2af03ce`

---
### `aarch64-darwin`

  :x: 5 packages failed to build:

- python312Packages.ruff
- python312Packages.ruff.dist (python312Packages.ruff.dist.dist)
- python313Packages.ruff
- python313Packages.ruff.dist (python313Packages.ruff.dist.dist)
- ruff

---

Error logs: `aarch64-darwin`

ruff
<pre>    1       │-/home/ferris/project/notebook.ipynb:1:1: E902 Permission denied (os error 13)
    2       │-/home/ferris/project/pyproject.toml:1:1: E902 Permission denied (os error 13)
          0 │+␛[1m/home/ferris/project/code.py␛[0m␛[36m:␛[0m1␛[36m:␛[0m1␛[36m:␛[0m ␛[1m␛[31mE902␛[0m Permission denied (os error 13)
          1 │+␛[1m/home/ferris/project/notebook.ipynb␛[0m␛[36m:␛[0m1␛[36m:␛[0m1␛[36m:␛[0m ␛[1m␛[31mE902␛[0m Permission denied (os error 13)
          2 │+␛[1m/home/ferris/project/pyproject.toml␛[0m␛[36m:␛[0m1␛[36m:␛[0m1␛[36m:␛[0m ␛[1m␛[31mE902␛[0m Permission denied (os error 13)
────────────┴───────────────────────────────────────────────────────────────────
To update snapshots run `cargo insta review`
Stopped on the first failure. Run `cargo insta test` to run all snapshots.

thread 'commands::check::test::unreadable_files' panicked at /nix/var/nix/builds/nix-build-ruff-0.12.5.drv-0/ruff-0.12.5-vendor/insta-1.43.1/src/runtime.rs:679:13:
snapshot assertion for 'E902_E902.py' failed in line 298
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    commands::check::test::unreadable_files

test result: FAILED(B. 15 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 1.75s

error: test failed, to rerun pass `-p ruff --lib`</pre>
