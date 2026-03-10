From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfr: init at 0.9.6
Date: Tue, 10 Mar 2026 20:29:03 +0000
Message-ID: <498626.c4034255023@nixpkgs.nixlore.dev>
In-Reply-To: <498626@nixpkgs.nixlore.dev>
References: <498626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498626#issuecomment-4034255023
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 498626`
Commit: [`eecdbb60b32f1c2fb001fb255697bd1c4f0e46e3`](https://github.com/NixOS/nixpkgs/commit/eecdbb60b32f1c2fb001fb255697bd1c4f0e46e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eecdbb60b32f1c2fb001fb255697bd1c4f0e46e3..pull/498626/head))
Merge: [`46e33a271f14e6a616ee0e6bf47d748d69de8aa0`](https://github.com/NixOS/nixpkgs/commit/46e33a271f14e6a616ee0e6bf47d748d69de8aa0)

Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/22921608499

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-498626-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tom-public:Ud9mMj36/fwUFnytS6klkXzaZKDDVpRU/2Vzx/fo3nE=
  ' \
  /nix/store/09cz0748gd0k62z0zxqc69s3xdiz9n9d-xfr-0.9.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-498626-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tom-public:Ud9mMj36/fwUFnytS6klkXzaZKDDVpRU/2Vzx/fo3nE=
  ' \
  /nix/store/r7vf7805pyrbkv6cvpbhfacsn8r29ycb-xfr-0.9.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xfr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xfr

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- xfr

---

Error logs: `x86_64-darwin`

xfr
<pre>test tui::widgets::tests::test_sparkline_chars ... ok
test udp::tests::test_jitter_calculator ... ok
test udp::tests::test_packet_header_roundtrip ... ok
test udp::tests::test_packet_tracker ... ok

failures:

---- net::tests::test_resolve_localhost_v4 stdout ----

thread &#x27;net::tests::test_resolve_localhost_v4&#x27; (138254) panicked at src/net.rs:668:76:
called `Result::unwrap()` on an `Err` value: Custom { kind: Uncategorized, error: &quot;failed to lookup address information: nodename nor servname provided, or not known&quot; }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    net::tests::test_resolve_localhost_v4

test result: FAILED. 74 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s

error: test failed, to rerun pass `--lib`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- xfr

---

Error logs: `aarch64-darwin`

xfr
<pre>test tui::widgets::tests::test_sparkline_chars ... ok
test udp::tests::test_jitter_calculator ... ok
test udp::tests::test_packet_header_roundtrip ... ok
test udp::tests::test_packet_tracker ... ok

failures:

---- net::tests::test_resolve_localhost_v4 stdout ----

thread &#x27;net::tests::test_resolve_localhost_v4&#x27; (50218) panicked at src/net.rs:668:76:
called `Result::unwrap()` on an `Err` value: Custom { kind: Uncategorized, error: &quot;failed to lookup address information: nodename nor servname provided, or not known&quot; }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    net::tests::test_resolve_localhost_v4

test result: FAILED. 74 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s

error: test failed, to rerun pass `--lib`</pre>
