From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duplicati: 2.2.0.1 -> 2.2.0.3
Date: Thu, 05 Feb 2026 11:19:53 +0000
Message-ID: <487175.c3852964190@nixpkgs.nixlore.dev>
In-Reply-To: <487175@nixpkgs.nixlore.dev>
References: <487175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487175#issuecomment-3852964190
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# [nixpkgs-reviewd](https://github.com/Bot-wxt1221/nixpkgs-reviewd) workflow finished

**Status and logs**: https://github.com/Bot-wxt1221/nixpkgs-reviewd/actions/runs/21705929346

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 487175`
Commit: `9823547b7ab898e377d1723f1f5f015bbd18d16b`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- duplicati

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `aarch64-darwin`

duplicati
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/r8n3w1g8nrpankvnsaj6x5s50n6540m5-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/3lgq26x2zdpia63gnambain25yvl1l2z-fix-unit-tests.patch
patching file Duplicati/UnitTest/Issue6504.cs
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file Duplicati/UnitTest/Issue6504.cs.rej</pre>
