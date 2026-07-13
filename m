From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipatool: 2.3.0 -> 2.3.1
Date: Mon, 13 Jul 2026 11:38:42 +0000
Message-ID: <540144.c4957534014@nixpkgs.nixlore.dev>
In-Reply-To: <540144@nixpkgs.nixlore.dev>
References: <540144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540144#issuecomment-4957534014
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540144`
Commit: `8cb5c67c457908b6fa68916074bbc245c988c62b`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- ipatool

---

ipatool
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/0c72ab685k4an7l11rlxs9zj0kmrkn41-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage .
vendor/github.com/byteness/keyring/opcommon.go:12:2: cannot find module providing package github.com/1password/onepassword-sdk-go: import lookup disabled by -mod=vendor</pre>
