From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo-unwrapped: 2.5.8 -> 2.6.1
Date: Thu, 20 Nov 2025 16:45:49 +0000
Message-ID: <457482.c3559044140@nixpkgs.nixlore.dev>
In-Reply-To: <457482@nixpkgs.nixlore.dev>
References: <457482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457482#issuecomment-3559044140
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 457482`
Commit: `007bcfaeb20f3592e94dfff75e868e31170bb70f`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- modrinth-app
- modrinth-app-unwrapped

  :white_check_mark: 5 packages built:

- gitbutler
- perses
- perses.cue
- turbo
- turbo-unwrapped

---

Error logs: `x86_64-linux`

modrinth-app-unwrapped
<pre>   Compiling pango v0.18.3
   Compiling soup3 v0.5.0
   Compiling gdk v0.18.2
   Compiling gdkx11 v0.18.2
   Compiling sqlx v0.8.6
   Compiling webkit2gtk v2.0.1
   Compiling tao v0.34.0
   Compiling muda v0.17.0
   Compiling tauri-plugin-single-instance v2.3.0
error: struct `OfflinePayload` is never constructed
   --&gt; packages/app-lib/src/event/mod.rs:195:12
    |
195 | pub struct OfflinePayload {
    |            ^^^^^^^^^^^^^^
    |
    = note: `-D dead-code` implied by `-D warnings`
    = help: to override `-D warnings` add `#[allow(dead_code)]`

error: could not compile `theseus` (lib) due to 1 previous error
       Error failed to build app: failed to build app</pre>
