From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boringssl: 0.20260526.0 -> 0.20260803.0
Date: Mon, 03 Aug 2026 10:43:24 +0000
Message-ID: <548746.c5165331911@nixpkgs.nixlore.dev>
In-Reply-To: <548746@nixpkgs.nixlore.dev>
References: <548746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548746#issuecomment-5165331911
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 548746`
Commit: `847b648097a5cf5b4dc71a6e4d47a22a26b189e7`

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- mautrix-signal

  :x: 1 package failed to build:

- trusttunnel-endpoint

  :white_check_mark: 3 packages built:

- boringssl
- libsignal-ffi
- signal-desktop

---

trusttunnel-endpoint
<pre>    |
help: a constant with a similar name exists
    |
777 -             ffi::SSL_CURVE_SECP224R1 =&gt; Some(ffi::NID_secp224r1),
777 +             ffi::SSL_CURVE_SECP256R1 =&gt; Some(ffi::NID_secp224r1),
    |

   Compiling http v0.2.12
   Compiling rustls-pemfile v2.2.0
   Compiling iana-time-zone v0.1.64
   Compiling octets v0.3.4
   Compiling cfg_aliases v0.1.1
   Compiling oid-registry v0.6.1
   Compiling clap_lex v0.7.6
   Compiling debug_panic v0.2.1
   Compiling iri-string v0.7.9
Some errors have detailed explanations: E0425, E0531.
For more information about an error, try `rustc --explain E0425`.
error: could not compile `boring` (lib) due to 2 previous errors
warning: build failed, waiting for other jobs to finish...</pre>
