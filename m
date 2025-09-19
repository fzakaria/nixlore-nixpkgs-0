From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphest: init at 1.8.2-unstable-2026-01-21
Date: Fri, 19 Sep 2025 08:20:49 +0000
Message-ID: <444217.c3311139637@nixpkgs.nixlore.dev>
In-Reply-To: <444217@nixpkgs.nixlore.dev>
References: <444217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444217#issuecomment-3311139637
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444217`
Commit: [`d439734aad19f66142e76681c4bbba650f30f2d6`](https://github.com/NixOS/nixpkgs/commit/d439734aad19f66142e76681c4bbba650f30f2d6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d439734aad19f66142e76681c4bbba650f30f2d6..pull/444217/head))
Merge: [`049639fe9bec6587aa98f7a33755967b4d564f15`](https://github.com/NixOS/nixpkgs/commit/049639fe9bec6587aa98f7a33755967b4d564f15)

Logs: https://github.com/UlyssesZh/nixpkgs-review-gha/actions/runs/17849448744

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- graphest

---
### `aarch64-linux`

  :x: 1 package failed to build:

- graphest

---

Error logs: `aarch64-linux`

graphest
<pre>&#x27;haswell&#x27; is not a recognized processor for this target (ignoring processor)
&#x27;haswell&#x27; is not a recognized processor for this target (ignoring processor)
error: failed to run custom build command for `graphest-fftw-sys v0.1.0 (/build/source/rust/graphest-fftw-sys)`

Caused by:
  process didn&#x27;t exit successfully: `/build/source/target/release/build/graphest-fftw-sys-46ce14dff973e029/build-script-build` (exit status: 101)
  --- stderr

  thread &#x27;main&#x27; panicked at rust/graphest-fftw-sys/build.rs:25:61:
  called `Result::unwrap()` on an `Err` value: NotPresent
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
&#x27;haswell&#x27; is not a recognized processor for this target (ignoring processor)
&#x27;haswell&#x27; is not a recognized processor for this target (ignoring processor)
&#x27;haswell&#x27; is not a recognized processor for this target (ignoring processor)
&#x27;haswell&#x27; is not a recognized processor for this target (ignoring processor)
&#x27;haswell&#x27; is not a recognized processor for this target (ignoring processor)
&#x27;haswell&#x27; is not a recognized processor for this target (ignoring processor)
&#x27;haswell&#x27; is not a recognized processor for this target (ignoring processor)
&#x27;haswell&#x27; is not a recognized processor for this target (ignoring processor)</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- graphest

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- graphest

---

Error logs: `aarch64-darwin`

graphest
<pre>&#x27;haswell&#x27; is not a recognized processor for this target (ignoring processor)
&#x27;haswell&#x27; is not a recognized processor for this target (ignoring processor)
&#x27;haswell&#x27; is not a recognized processor for this target (ignoring processor)
&#x27;haswell&#x27; is not a recognized processor for this target (ignoring processor)
&#x27;haswell&#x27; is not a recognized processor for this target (ignoring processor)
&#x27;haswell&#x27; is not a recognized processor for this target (ignoring processor)
&#x27;haswell&#x27; is not a recognized processor for this target (ignoring processor)
&#x27;haswell&#x27; is not a recognized processor for this target (ignoring processor)
&#x27;haswell&#x27; is not a recognized processor for this target (ignoring processor)
&#x27;haswell&#x27; is not a recognized processor for this target (ignoring processor)
error: failed to run custom build command for `graphest-fftw-sys v0.1.0 (/nix/build/nix-build-graphest-1.3.3.drv-25586-1876530147/source/rust/graphest-fftw-sys)`

Caused by:
  process didn&#x27;t exit successfully: `/nix/build/nix-build-graphest-1.3.3.drv-25586-1876530147/source/target/release/build/graphest-fftw-sys-92c041e37b26ad4b/build-script-build` (exit status: 101)
  --- stderr

  thread &#x27;main&#x27; panicked at rust/graphest-fftw-sys/build.rs:25:61:
  called `Result::unwrap()` on an `Err` value: NotPresent
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
