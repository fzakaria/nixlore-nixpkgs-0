From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] lockbook-desktop: fix missing runtime wayland
Date: Sat, 31 Oct 2026 20:12:17 +0000
Message-ID: <581492.c6548564419@nixpkgs.nixlore.dev>
In-Reply-To: <581492@nixpkgs.nixlore.dev>
References: <581492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581492#issuecomment-6548564419
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581492`
Commit: `644069e8754a42b004b4fb8088032c9d8b99e917`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- lockbook-desktop

---

Error logs: `x86_64-linux`

lockbook-desktop
<pre>  --&gt; /build/lockbook-desktop-26.10.15-vendor/source-registry-0/db-rs-0.4.0/src/log.rs:56:48
   |
56 |         let directory = if config.log_location.is_empty() {
   |                                                ^^^^^^^^
   |
   = note: see issue #148494 &lt;https://github.com/rust-lang/rust/issues/148494&gt; for more information

error[E0658]: use of unstable library feature `path_is_empty`
   --&gt; /build/lockbook-desktop-26.10.15-vendor/source-registry-0/db-rs-0.4.0/src/log.rs:103:48
    |
103 |         let directory = if config.log_location.is_empty() {
    |                                                ^^^^^^^^
    |
    = note: see issue #148494 &lt;https://github.com/rust-lang/rust/issues/148494&gt; for more information

   Compiling xkbcommon-dl v0.4.2
   Compiling emojis v0.8.2
For more information about this error, try `rustc --explain E0658`.
error: could not compile `db-rs` (lib) due to 2 previous errors
warning: build failed, waiting for other jobs to finish...</pre>
