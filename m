From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pokemmo-installer: drop, pokemmo: init at 32920
Date: Thu, 20 Aug 2026 07:31:06 +0000
Message-ID: <554418.c5352812583@nixpkgs.nixlore.dev>
In-Reply-To: <554418@nixpkgs.nixlore.dev>
References: <554418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554418#issuecomment-5352812583
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it fails to build without sandbox

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 554418`
Commit: `5f9730bba5b454c623b278e4fe97f6202666aba6`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- pokemmo

---

pokemmo
<pre>structuredAttrs is enabled
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/cvjhh1s5bg4yhpc4fskhbbzdqkj7dkmi-PokeMMO-v62.dmg
unpacker produced multiple directories</pre>
