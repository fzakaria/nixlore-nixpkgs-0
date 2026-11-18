From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadical: 3.0.1 -> 3.1.0
Date: Wed, 18 Nov 2026 07:41:31 +0000
Message-ID: <589712.c6972308722@nixpkgs.nixlore.dev>
In-Reply-To: <589712@nixpkgs.nixlore.dev>
References: <589712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589712#issuecomment-6972308722
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 589712`
Commit: `950b3937a9a2a7823fac3d3ca7ae5b59a3ea955d`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- cadical

---

cadical
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/5b6zvq8sj56rfhl4ipdq3w0gy6r6yzzs-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation cadical-3.1.0: ERROR: pattern run\ parcompwrite doesn&#x27;t match anything in file &#x27;test/api/run.sh&#x27;</pre>
