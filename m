From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluux-messenger: 0.17.4 -> 0.18.1
Date: Sun, 25 Oct 2026 11:55:20 +0000
Message-ID: <577369.c6397313245@nixpkgs.nixlore.dev>
In-Reply-To: <577369@nixpkgs.nixlore.dev>
References: <577369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577369#issuecomment-6397313245
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577369`
Commit: `fe55d064b325282b15a24f393876e53e594f4eab`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- fluux-messenger

---

fluux-messenger
<pre>  process didn&#x27;t exit successfully: `/nix/var/nix/builds/nix-20771-74864521/fluux-messenger-0.18.0-source/apps/fluux/src-tauri/target/release/build/fluux-83ff4a53a1f92179/build-script-build` (exit status: 101)
  --- stdout
  cargo:rustc-env=GIT_HASH=unknown
  cargo:rerun-if-env-changed=TAURI_CONFIG
  cargo:rerun-if-env-changed=APPLE_TEAM_ID
  cargo:rerun-if-env-changed=APPLE_SIGNING_IDENTITY
  cargo:rerun-if-changed=../scripts/tauri-macos-share.mjs
  cargo:rerun-if-changed=tauri.conf.json
  cargo:rerun-if-changed=tauri.macos.conf.json
  cargo:rerun-if-changed=Info.plist
  cargo:rerun-if-changed=Entitlements.plist

  --- stderr
  spawnSync /usr/bin/plutil EPERM

  thread &#x27;main&#x27; (23848481) panicked at build.rs:31:9:
  Could not prepare macOS sharing metadata
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
       Error failed to build app: failed to build app</pre>
