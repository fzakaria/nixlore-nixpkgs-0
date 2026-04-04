From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chiri: init at 0.8.0
Date: Sat, 04 Apr 2026 16:32:05 +0000
Message-ID: <506574.c4187364509@nixpkgs.nixlore.dev>
In-Reply-To: <506574@nixpkgs.nixlore.dev>
References: <506574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506574#issuecomment-4187364509
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506574`
Commit: `ba80351cdf105ce7c01a63b7a490ff9fadb23066`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- chiri

---

Error logs: `x86_64-linux`

chiri
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/ih6j0f3r9kldkn4kbd64fl2qcl7iy6a8-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteInPlace called without any files to operate on (files must come before options!)</pre>
