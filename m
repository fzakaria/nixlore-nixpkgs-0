From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [25.05] matrix-continuwuity: 0.5.0-rc.6 -> 0.5.0-rc.8
Date: Sat, 04 Oct 2025 20:52:59 +0000
Message-ID: <448579.c3368533432@nixpkgs.nixlore.dev>
In-Reply-To: <448579@nixpkgs.nixlore.dev>
References: <448579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448579#issuecomment-3368533432
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 448579 --additional-package matrix-continuwuity.tests`
Commit: `795d3eb6770a793e1b7050cac0e7e9b1829c0c98`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- matrix-continuwuity
- matrix-continuwuity.tests.matrix-continuwuity
- matrix-continuwuity.tests.version

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- matrix-continuwuity
- matrix-continuwuity.tests.matrix-continuwuity
- matrix-continuwuity.tests.version

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- matrix-continuwuity
- matrix-continuwuity.tests.version

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- matrix-continuwuity
- matrix-continuwuity.tests.version

---

Error logs: `x86_64-linux`

matrix-continuwuity
<pre>   Compiling tokio-rustls v0.26.2
   Compiling hyper-rustls v0.27.7
   Compiling axum-server v0.7.2
   Compiling reqwest v0.12.15
   Compiling axum-server-dual-protocol v0.7.0
   Compiling recaptcha-verify v0.1.6
   Compiling ruma v0.10.1 (https://forgejo.ellis.link/continuwuation/ruwuma?rev=d18823471ab3c09e77ff03eea346d4c07e572654#d1882347)
   Compiling conduwuit_core v0.5.0-rc.8 (/build/source/src/core)
   Compiling conduwuit_database v0.5.0-rc.8 (/build/source/src/database)
   Compiling conduwuit_service v0.5.0-rc.8 (/build/source/src/service)
error[E0658]: use of unstable library feature `unsigned_is_multiple_of`
   --&gt; src/service/rooms/state_compressor/mod.rs:455:28
    |
455 |     debug_assert!(value.len().is_multiple_of(STRIDE), &quot;value not aligned to stride&quot;);
    |                               ^^^^^^^^^^^^^^
    |
    = note: see issue #128101 &lt;https://github.com/rust-lang/rust/issues/128101&gt; for more information

For more information about this error, try `rustc --explain E0658`.
error: could not compile `conduwuit_service` (lib) due to 1 previous error</pre>

---

Error logs: `aarch64-linux`

matrix-continuwuity
<pre>   Compiling axum-server-dual-protocol v0.7.0
   Compiling recaptcha-verify v0.1.6
   Compiling ruma-appservice-api v0.10.0 (https://forgejo.ellis.link/continuwuation/ruwuma?rev=d18823471ab3c09e77ff03eea346d4c07e572654#d1882347)
   Compiling ruma-push-gateway-api v0.9.0 (https://forgejo.ellis.link/continuwuation/ruwuma?rev=d18823471ab3c09e77ff03eea346d4c07e572654#d1882347)
   Compiling ruma-client-api v0.18.0 (https://forgejo.ellis.link/continuwuation/ruwuma?rev=d18823471ab3c09e77ff03eea346d4c07e572654#d1882347)
   Compiling ruma-federation-api v0.9.0 (https://forgejo.ellis.link/continuwuation/ruwuma?rev=d18823471ab3c09e77ff03eea346d4c07e572654#d1882347)
   Compiling ruma v0.10.1 (https://forgejo.ellis.link/continuwuation/ruwuma?rev=d18823471ab3c09e77ff03eea346d4c07e572654#d1882347)
   Compiling conduwuit_core v0.5.0-rc.8 (/build/source/src/core)
   Compiling conduwuit_database v0.5.0-rc.8 (/build/source/src/database)
   Compiling conduwuit_service v0.5.0-rc.8 (/build/source/src/service)
error[E0658]: use of unstable library feature `unsigned_is_multiple_of`
   --&gt; src/service/rooms/state_compressor/mod.rs:455:28
    |
455 |     debug_assert!(value.len().is_multiple_of(STRIDE), &quot;value not aligned to stride&quot;);
    |                               ^^^^^^^^^^^^^^
    |
    = note: see issue #128101 &lt;https://github.com/rust-lang/rust/issues/128101&gt; for more information

For more information about this error, try `rustc --explain E0658`.
error: could not compile `conduwuit_service` (lib) due to 1 previous error</pre>

---

Error logs: `x86_64-darwin`

matrix-continuwuity
<pre>   Compiling rustls-webpki v0.103.6
   Compiling tokio-rustls v0.26.2
   Compiling hyper-rustls v0.27.7
   Compiling axum-server v0.7.2
   Compiling reqwest v0.12.15
   Compiling axum-server-dual-protocol v0.7.0
   Compiling conduwuit_core v0.5.0-rc.8 (/nix/var/nix/builds/nix-93526-560445911/source/src/core)
   Compiling recaptcha-verify v0.1.6
   Compiling conduwuit_database v0.5.0-rc.8 (/nix/var/nix/builds/nix-93526-560445911/source/src/database)
   Compiling conduwuit_service v0.5.0-rc.8 (/nix/var/nix/builds/nix-93526-560445911/source/src/service)
error[E0658]: use of unstable library feature `unsigned_is_multiple_of`
   --&gt; src/service/rooms/state_compressor/mod.rs:455:28
    |
455 |     debug_assert!(value.len().is_multiple_of(STRIDE), &quot;value not aligned to stride&quot;);
    |                               ^^^^^^^^^^^^^^
    |
    = note: see issue #128101 &lt;https://github.com/rust-lang/rust/issues/128101&gt; for more information

For more information about this error, try `rustc --explain E0658`.
error: could not compile `conduwuit_service` (lib) due to 1 previous error</pre>

---

Error logs: `aarch64-darwin`

matrix-continuwuity
<pre>   Compiling askama_derive v0.14.0
error[E0658]: use of unstable library feature `unsigned_is_multiple_of`
   --&gt; src/service/rooms/state_compressor/mod.rs:455:28
    |
455 |     debug_assert!(value.len().is_multiple_of(STRIDE), &quot;value not aligned to stride&quot;);
    |                               ^^^^^^^^^^^^^^
    |
    = note: see issue #128101 &lt;https://github.com/rust-lang/rust/issues/128101&gt; for more information

   Compiling axum-client-ip v0.6.1
   Compiling hmac v0.12.1
   Compiling pin-project-internal v1.1.10
   Compiling arc-swap v1.7.1
   Compiling axum-server v0.7.2
   Compiling pin-project v1.1.10
   Compiling askama v0.14.0
   Compiling axum-server-dual-protocol v0.7.0
   Compiling tower-http v0.6.6
For more information about this error, try `rustc --explain E0658`.
error: could not compile `conduwuit_service` (lib) due to 1 previous error</pre>
