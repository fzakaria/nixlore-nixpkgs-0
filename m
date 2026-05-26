From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-proxy: init at 0.1.4
Date: Tue, 26 May 2026 14:38:33 +0000
Message-ID: <520318.c4545144355@nixpkgs.nixlore.dev>
In-Reply-To: <520318@nixpkgs.nixlore.dev>
References: <520318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520318#issuecomment-4545144355
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520318`
Commit: [`3afdee6cdc7ca392344c98d6abdef7707fb18595`](https://github.com/NixOS/nixpkgs/commit/3afdee6cdc7ca392344c98d6abdef7707fb18595) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3afdee6cdc7ca392344c98d6abdef7707fb18595..pull/520318/head))
Merge: [`4fe933f9ab809209267352316ab7056aa562da6e`](https://github.com/NixOS/nixpkgs/commit/4fe933f9ab809209267352316ab7056aa562da6e)

Logs: https://github.com/hmenke/nixpkgs-review-gha/actions/runs/26454520269

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wl-proxy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wl-proxy

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- wl-proxy

---

Error logs: `x86_64-darwin`

wl-proxy
<pre>   Compiling memmap2 v0.9.9
   Compiling tinyvec_macros v0.1.1
   Compiling arrayref v0.3.9
   Compiling bitflags v2.10.0
   Compiling tiny-skia-path v0.11.4
   Compiling tinyvec v1.10.0
   Compiling const-random v0.1.18
   Compiling kurbo v0.11.3
   Compiling unicode-properties v0.1.4
   Compiling option-ext v0.2.0
error[E0308]: mismatched types
   --&gt; wl-proxy/src/state/builder.rs:111:27
    |
111 |                 sun_path: [0; 108],
    |                           ^^^^^^^^ expected an array with a size of 104, found one with a size of 108

Some errors have detailed explanations: E0063, E0308, E0422, E0425.
For more information about an error, try `rustc --explain E0063`.
error: could not compile `wl-proxy` (lib) due to 35 previous errors
warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- wl-proxy

---

Error logs: `aarch64-darwin`

wl-proxy
<pre>    |                            ^^^^^^^^^^^ missing `sun_len`

   Compiling clap_complete v4.5.61
   Compiling fdeflate v0.3.7
   Compiling memmap2 v0.9.9
   Compiling bitflags v2.10.0
   Compiling tinyvec_macros v0.1.1
   Compiling arrayref v0.3.9
   Compiling tinyvec v1.10.0
   Compiling tiny-skia-path v0.11.4
error[E0308]: mismatched types
   --&gt; wl-proxy/src/state/builder.rs:111:27
    |
111 |                 sun_path: [0; 108],
    |                           ^^^^^^^^ expected an array with a size of 104, found one with a size of 108

Some errors have detailed explanations: E0063, E0308, E0422, E0425.
For more information about an error, try `rustc --explain E0063`.
error: could not compile `wl-proxy` (lib) due to 35 previous errors
warning: build failed, waiting for other jobs to finish...</pre>
