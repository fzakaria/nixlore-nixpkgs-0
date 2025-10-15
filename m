From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flying-carpet: init at 9.0.0
Date: Wed, 15 Oct 2025 13:47:15 +0000
Message-ID: <451842.c3406535792@nixpkgs.nixlore.dev>
In-Reply-To: <451842@nixpkgs.nixlore.dev>
References: <451842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451842#issuecomment-3406535792
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451842`
Commit: [`88bd951bfe140a55af8edae88a6c4a474bf6ddf6`](https://github.com/NixOS/nixpkgs/commit/88bd951bfe140a55af8edae88a6c4a474bf6ddf6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/88bd951bfe140a55af8edae88a6c4a474bf6ddf6..pull/451842/head))
Merge: [`8bd99122833dc269c837b5d97a95f17c457b4cd5`](https://github.com/NixOS/nixpkgs/commit/8bd99122833dc269c837b5d97a95f17c457b4cd5)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18527722180

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- flying-carpet

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- flying-carpet

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- flying-carpet

---

Error logs: `x86_64-darwin`

flying-carpet
<pre>
  The system library `dbus-1` required by crate `libdbus-sys` was not found.
  The file `dbus-1.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  The PKG_CONFIG_PATH environment variable is not set.

  HINT: if you have installed the library, try setting PKG_CONFIG_PATH to the directory containing `dbus-1.pc`.

  One possible solution is to check whether packages
  &#x27;libdbus-1-dev&#x27; and &#x27;pkg-config&#x27; are installed:
  On Ubuntu:
  sudo apt install libdbus-1-dev pkg-config
  On Fedora:
  sudo dnf install dbus-devel pkgconf-pkg-config

  thread &#x27;main&#x27; panicked at /nix/build/nix-7008-137691330/flying-carpet-9.0.0-vendor/libdbus-sys-0.2.5/build.rs:25:9:
  explicit panic
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
       Error failed to build app:</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- flying-carpet

---

Error logs: `aarch64-darwin`

flying-carpet
<pre>
  The system library `dbus-1` required by crate `libdbus-sys` was not found.
  The file `dbus-1.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  The PKG_CONFIG_PATH environment variable is not set.

  HINT: if you have installed the library, try setting PKG_CONFIG_PATH to the directory containing `dbus-1.pc`.

  One possible solution is to check whether packages
  &#x27;libdbus-1-dev&#x27; and &#x27;pkg-config&#x27; are installed:
  On Ubuntu:
  sudo apt install libdbus-1-dev pkg-config
  On Fedora:
  sudo dnf install dbus-devel pkgconf-pkg-config

  thread &#x27;main&#x27; panicked at /nix/build/nix-11485-311263330/flying-carpet-9.0.0-vendor/libdbus-sys-0.2.5/build.rs:25:9:
  explicit panic
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
       Error failed to build app:</pre>
