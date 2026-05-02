From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warp-terminal: 0.2026.04.15.08.45.stable_04 -> 0.2026.06.03.09.49.stable_01
Date: Sat, 02 May 2026 08:51:10 +0000
Message-ID: <515772.c4363443274@nixpkgs.nixlore.dev>
In-Reply-To: <515772@nixpkgs.nixlore.dev>
References: <515772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515772#issuecomment-4363443274
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 515772`
Commit: `289c36f6fa511d2db44e1845ca5b9612bed96694`

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- warp-terminal

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- warp-terminal

---

Error logs: `x86_64-darwin`

warp-terminal
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/kvb8nyph8ginswlwjwh0sy0lyfpc9xw2-Warp.dmg
error: only HFS file systems are supported.
do not know how to unpack source archive /nix/store/kvb8nyph8ginswlwjwh0sy0lyfpc9xw2-Warp.dmg</pre>

---

Error logs: `aarch64-darwin`

warp-terminal
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/kvb8nyph8ginswlwjwh0sy0lyfpc9xw2-Warp.dmg
error: only HFS file systems are supported.
do not know how to unpack source archive /nix/store/kvb8nyph8ginswlwjwh0sy0lyfpc9xw2-Warp.dmg</pre>
