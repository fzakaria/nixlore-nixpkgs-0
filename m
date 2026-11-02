From: "baptiste0928" <baptiste0928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agent-browser: 0.41.0 -> 0.41.1
Date: Mon, 02 Nov 2026 09:03:00 +0000
Message-ID: <582131.c6573166623@nixpkgs.nixlore.dev>
In-Reply-To: <582131@nixpkgs.nixlore.dev>
References: <582131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582131#issuecomment-6573166623
X-GitHub-Login: baptiste0928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 582131`
Commit: `db9da24f4028bb4ff10cfd9e9f2e10677ddb3027`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- agent-browser

---

agent-browser
<pre>thread &#x27;install_fetches_manifest_with_explicit_and_native_trust&#x27; (109147) panicked at tests/tls_cli.rs:370:9:
assertion `left == right` failed: [&quot;--ca-cert&quot;, &quot;/nix/var/nix/builds/nix-4044-3138225726/.tmpibJI3Y/installer.pem&quot;, &quot;install&quot;]: ✗ Could not run `sw_vers -productVersion`: No such file or directory (os error 2). Ensure macOS system utilities are available.

  left: false
 right: true
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- install_rejects_an_invalid_explicit_ca_before_network_or_daemon stdout ----

thread &#x27;install_rejects_an_invalid_explicit_ca_before_network_or_daemon&#x27; (109214) panicked at tests/tls_cli.rs:340:5:
assertion failed: String::from_utf8_lossy(&amp;out.stderr).contains(&quot;invalid.pem&quot;)

failures:
    install_fetches_manifest_with_explicit_and_native_trust
    install_rejects_an_invalid_explicit_ca_before_network_or_daemon

test result: FAILED(B. 10 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 9.08s

error: test failed, to rerun pass `--test tls_cli`</pre>
