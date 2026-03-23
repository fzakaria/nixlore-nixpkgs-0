From: "Knuspii" <Knuspii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdns-scanner: 0.26.2 -> 0.26.3
Date: Mon, 23 Mar 2026 19:54:53 +0000
Message-ID: <502773.c4113311960@nixpkgs.nixlore.dev>
In-Reply-To: <502773@nixpkgs.nixlore.dev>
References: <502773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502773#issuecomment-4113311960
X-GitHub-Login: Knuspii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502773`
Commit: [`0ab3e522b33d29ce5842b469c280e5c4e1384d87`](https://github.com/NixOS/nixpkgs/commit/0ab3e522b33d29ce5842b469c280e5c4e1384d87) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0ab3e522b33d29ce5842b469c280e5c4e1384d87..pull/502773/head))
Merge: [`795b962f38b4ecdb0fe1bc6c7e53b7c85d24dfa8`](https://github.com/NixOS/nixpkgs/commit/795b962f38b4ecdb0fe1bc6c7e53b7c85d24dfa8)

Logs: https://github.com/Knuspii/nixpkgs-review-gha/actions/runs/23456700528

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mdns-scanner

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mdns-scanner

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:
  **The failures are limited to tests; the build itself succeeds.**

- mdns-scanner

---

Error logs: `x86_64-darwin`

mdns-scanner
<pre>   16    16 │ &quot;        ┌──────────────────────────────────────────────────────────────┐        &quot;
   17    17 │ &quot;        │         &lt;Ctrl-S&gt;: save config | &lt;Enter/Space&gt;: modify        │        &quot;
   18    18 │ &quot;        └──────────────────────────────────────────────────────────────┘        &quot;
────────────┴───────────────────────────────────────────────────────────────────
To update snapshots run `cargo insta review`
Stopped on the first failure. Run `cargo insta test` to run all snapshots.

thread &#x27;test_render_default_config_editor_box_next_tab&#x27; (72363) panicked at /nix/build/nix-5029-1685056030/mdns-scanner-0.26.3-vendor/source-registry-0/insta-1.46.3/src/runtime.rs:719:13:
snapshot assertion for &#x27;render_default_config_editor_box_next_tab&#x27; failed in line 99
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    test_render_default
    test_render_default_config_editor_box
    test_render_default_config_editor_box_next_tab

test result: FAILED. 3 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out; finished in 1.79s

error: test failed, to rerun pass `--test snapshots`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mdns-scanner
