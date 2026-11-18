From: "Superredstone" <Superredstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] horizon: init at 0.2.87 & 2026-12-07
Date: Wed, 18 Nov 2026 06:54:37 +0000
Message-ID: <580999.c6971448954@nixpkgs.nixlore.dev>
In-Reply-To: <580999@nixpkgs.nixlore.dev>
References: <580999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580999#issuecomment-6971448954
X-GitHub-Login: Superredstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580999`
Commit: `56f38b5ccf7259516f1a33d5d338fc5be1286fc4`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- horizon-launcher
- horizon-server

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- horizon-launcher
- horizon-server

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- horizon-server

---

horizon-server
<pre>   Compiling horizon-platform v0.1.0 (/build/source/crates/horizon-platform)
   Compiling horizon-chat-filter v0.1.0 (/build/source/crates/horizon-chat-filter)
   Compiling horizon-telemetry v0.1.0 (/build/source/crates/horizon-telemetry)
   Compiling horizon-server-launch v0.1.0 (/build/source/crates/horizon-server-launch)
   Compiling horizon-mod-vocab v0.1.0 (/build/source/crates/horizon-mod-vocab)
   Compiling horizon-engine-slots v0.1.0 (/build/source/crates/horizon-engine-slots)
   Compiling horizon-client v0.1.0 (/build/source/crates/horizon-client)
   Compiling horizon-mod-package v0.1.0 (/build/source/crates/horizon-mod-package)
   Compiling horizon-items v0.1.0 (/build/source/crates/horizon-items)
   Compiling horizon-command v0.1.0 (/build/source/crates/horizon-command)
   Compiling horizon-client-input v0.1.0 (/build/source/crates/horizon-client-input)
   Compiling horizon-client-render v0.1.0 (/build/source/crates/horizon-client-render)
   Compiling horizon-client-gameplay v0.1.0 (/build/source/crates/horizon-client-gameplay)
   Compiling horizon-gameplay v0.1.0 (/build/source/crates/horizon-gameplay)
    Finished `release` profile [optimized] target(s) in 11m 43s
Finished cargoBuildHook
buildPhase completed in 11 minutes 45 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install: cannot stat &#x27;target/x86_64-unknown-linux-gnu/release/horizon-client&#x27;: No such file or directory</pre>
