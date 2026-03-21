From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttl: 0.18.0 -> 0.19.0
Date: Sat, 21 Mar 2026 00:04:18 +0000
Message-ID: <495921.c4101532384@nixpkgs.nixlore.dev>
In-Reply-To: <495921@nixpkgs.nixlore.dev>
References: <495921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495921#issuecomment-4101532384
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495921`
Commit: [`96e408d990c36bb5e97a0f877b4ce21110d7eb26`](https://github.com/NixOS/nixpkgs/commit/96e408d990c36bb5e97a0f877b4ce21110d7eb26) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/96e408d990c36bb5e97a0f877b4ce21110d7eb26..pull/495921/head))
Merge: [`97a71c7ec12d41c8577b35043a41abd0dc180366`](https://github.com/NixOS/nixpkgs/commit/97a71c7ec12d41c8577b35043a41abd0dc180366)

Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/23366967158

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-495921-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tom-public:Ud9mMj36/fwUFnytS6klkXzaZKDDVpRU/2Vzx/fo3nE=
  ' \
  /nix/store/lmp7hv639m7nrcv7j0nv4w21gi15d2w4-ttl-0.19.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-495921-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tom-public:Ud9mMj36/fwUFnytS6klkXzaZKDDVpRU/2Vzx/fo3nE=
  ' \
  /nix/store/3b2w8cmcnp0n746xlfgknwj2pvb0m2cn-ttl-0.19.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ttl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ttl

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- ttl

---

Error logs: `x86_64-darwin`

ttl
<pre>test tui::views::settings::tests::test_settings_state_next_section ... ok
test tui::views::settings::tests::test_settings_state_select_cycles_display_mode ... ok
test tui::views::settings::tests::test_settings_state_theme_navigation ... ok
test update::tests::test_install_method_commands ... ok

failures:

---- probe::udp::tests::test_detect_source_ip_ipv4 stdout ----

thread &#x27;probe::udp::tests::test_detect_source_ip_ipv4&#x27; (96949) panicked at src/probe/udp.rs:234:17:
unexpected detect_source_ip IPv4 error in test: Operation not permitted (os error 1)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    probe::udp::tests::test_detect_source_ip_ipv4

test result: FAILED. 185 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.08s

error: test failed, to rerun pass `--lib`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- ttl

---

Error logs: `aarch64-darwin`

ttl
<pre>test tui::views::settings::tests::test_settings_state_select_cycles_display_mode ... ok
test tui::views::settings::tests::test_settings_state_theme_navigation ... ok
test update::tests::test_install_method_commands ... ok
test probe::correlate::tests::proptest_parse_icmp_no_panic ... ok

failures:

---- probe::udp::tests::test_detect_source_ip_ipv4 stdout ----

thread &#x27;probe::udp::tests::test_detect_source_ip_ipv4&#x27; (66401) panicked at src/probe/udp.rs:234:17:
unexpected detect_source_ip IPv4 error in test: Operation not permitted (os error 1)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    probe::udp::tests::test_detect_source_ip_ipv4

test result: FAILED. 185 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.03s

error: test failed, to rerun pass `--lib`</pre>
