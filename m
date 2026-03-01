From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-25.11] fleet: 4.76.2 -> 4.81.0
Date: Sun, 01 Mar 2026 19:01:37 +0000
Message-ID: <495561.c3980787506@nixpkgs.nixlore.dev>
In-Reply-To: <495561@nixpkgs.nixlore.dev>
References: <495561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495561#issuecomment-3980787506
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 495561`
Commit: `04ea16796883c14eacb6e25422f911a55b0c8538`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- fleetctl

  :white_check_mark: 1 package built:

- fleet

---

Error logs: `x86_64-linux`

fleetctl
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/mnp5jgf9ws35k9dzrk9w9ijnz8amc6zh-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./cmd/fleetctl
go: go.mod requires go &gt;= 1.25.7 (running go 1.25.6; GOTOOLCHAIN=local)</pre>
