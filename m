From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: init at 0.21.8
Date: Sat, 07 Feb 2026 12:16:58 +0000
Message-ID: <477892.c3864398563@nixpkgs.nixlore.dev>
In-Reply-To: <477892@nixpkgs.nixlore.dev>
References: <477892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477892#issuecomment-3864398563
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or put differently:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477892`
Commit: `2fad92ed9bc378a5999fed0a3c38304ec9b05dec`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- postgresql14Packages.pg_search
- postgresql15Packages.pg_search
- postgresql16Packages.pg_search
- postgresqlPackages.pg_search (postgresql17Packages.pg_search)
- postgresql18Packages.pg_search

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- postgresql14Packages.pg_search
- postgresql15Packages.pg_search
- postgresql16Packages.pg_search
- postgresqlPackages.pg_search (postgresql17Packages.pg_search)
- postgresql18Packages.pg_search

---

Error logs: `x86_64-linux`

postgresql14Packages.pg_search
<pre>

  Could not find directory of OpenSSL installation, and this `-sys` crate cannot
  proceed without this knowledge. If OpenSSL is installed and this crate had
  trouble finding it,  you can set the `OPENSSL_DIR` environment variable for the
  compilation process.

  Make sure you also have the development packages of openssl installed.
  For example, `libssl-dev` on Ubuntu or `openssl-devel` on Fedora.

  If you&#x27;re in a situation where you think the directory *should* be found
  automatically, please open a bug at https://github.com/rust-openssl/rust-openssl
  and include information about your system as well as this message.

  $HOST = x86_64-unknown-linux-gnu
  $TARGET = x86_64-unknown-linux-gnu
  openssl-sys = 0.9.111

warning: build failed, waiting for other jobs to finish...</pre>

---

Error logs: `aarch64-linux`

postgresql14Packages.pg_search
<pre>

  Could not find directory of OpenSSL installation, and this `-sys` crate cannot
  proceed without this knowledge. If OpenSSL is installed and this crate had
  trouble finding it,  you can set the `OPENSSL_DIR` environment variable for the
  compilation process.

  Make sure you also have the development packages of openssl installed.
  For example, `libssl-dev` on Ubuntu or `openssl-devel` on Fedora.

  If you&#x27;re in a situation where you think the directory *should* be found
  automatically, please open a bug at https://github.com/rust-openssl/rust-openssl
  and include information about your system as well as this message.

  $HOST = aarch64-unknown-linux-gnu
  $TARGET = aarch64-unknown-linux-gnu
  openssl-sys = 0.9.111

warning: build failed, waiting for other jobs to finish...</pre>
