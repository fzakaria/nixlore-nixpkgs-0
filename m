From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-gei: 1.27.0 -> 1.28.0
Date: Mon, 06 Apr 2026 22:38:42 +0000
Message-ID: <507369.c4195393692@nixpkgs.nixlore.dev>
In-Reply-To: <507369@nixpkgs.nixlore.dev>
References: <507369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507369#issuecomment-4195393692
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 507369`
Commit: `72f9688c53c1e12a390b47a1a552ada8d872bae9`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- gh-gei

---

Error logs: `aarch64-darwin`

gh-gei
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/zvgk4s2bw0yqx041d42hy5lmw56s296g-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configureNuget
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configureNuget&quot; }
=========/nix/store/cfp3jff8xi45q1dnkyc3vpj239h257k4-dotnet-sdk-wrapped-8.0.419/nix-support/setup-hook: line 39: 33610 Abort trap: 6              dotnet new nugetconfig</pre>
