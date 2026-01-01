From: "koalalorenzo" <koalalorenzo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] age-plugin-se: 0.1.4 -> 0.2.1
Date: Thu, 01 Jan 2026 23:34:03 +0000
Message-ID: <476072.c3704232263@nixpkgs.nixlore.dev>
In-Reply-To: <476072@nixpkgs.nixlore.dev>
References: <476072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476072#issuecomment-3704232263
X-GitHub-Login: koalalorenzo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 476072`
Commit: `d54aca3dd1ce07bf975c1c1f35ec46aa38f0a674`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- age-plugin-se

---

Error logs: `aarch64-darwin`

age-plugin-se
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/gkd4csm7hvns2n0z1rxvrxzly40r25ph-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j 10 -c release
warning: /var/empty/Library/org.swift.swiftpm/configuration is not accessible or not writable, disabling user-level cache features.
warning: /var/empty/Library/org.swift.swiftpm/security is not accessible or not writable, disabling user-level cache features.
warning: /var/empty/Library/Caches/org.swift.swiftpm is not accessible or not writable, disabling user-level cache features.
error: &#x27;source&#x27;: package &#x27;source&#x27; is using Swift tools version 6.2.0 but the installed version is 5.10.1</pre>
