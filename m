From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moxnotify: 0.1.0 -> 0.1.0-unstable-2026-05-09
Date: Sat, 16 May 2026 14:59:41 +0000
Message-ID: <520860.c4467198658@nixpkgs.nixlore.dev>
In-Reply-To: <520860@nixpkgs.nixlore.dev>
References: <520860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520860#issuecomment-4467198658
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 520860`
Commit: `0a9032b8c093e136ec32111792c7e0182a08d7e5`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- moxnotify

---

Error logs: `x86_64-linux`

moxnotify
<pre>   Compiling freedesktop-sound v0.1.0
   Compiling tower-http v0.6.8
   Compiling atomic_float v1.1.0
   Compiling wayland-protocols-wlr v0.3.9
   Compiling zstd v0.13.3
   Compiling tantivy-sstable v0.6.0
   Compiling tantivy-columnar v0.6.0
   Compiling tantivy v0.25.0
   Compiling moxui v0.1.0 (https://git.r0chd.pl/mox-desktop/moxui?rev=3743d88835b22c8ab4490b974cf0e12e49d13dec#3743d888)
   Compiling janitor v0.1.0 (/build/source/janitor)
   Compiling searcher v0.1.0 (/build/source/searcher)
    Finished `release` profile [optimized] target(s) in 5m 38s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 5 minutes 39 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing cargoInstallHook
substitute(): ERROR: file &#x27;/nix/store/5nbl2cdm1z7fvdi3wnbmsn5dyxi7qyxq-source/pl.mox.notify.service.in&#x27; does not exist</pre>
