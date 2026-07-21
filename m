From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tart: 2.30.6 -> 2.36.0
Date: Tue, 21 Jul 2026 12:21:42 +0000
Message-ID: <543726.c5033920046@nixpkgs.nixlore.dev>
In-Reply-To: <543726@nixpkgs.nixlore.dev>
References: <543726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543726#issuecomment-5033920046
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 543726`
Commit: `c6a8846c35be08d4ad1d1d0f88b844e951c22165`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tart

---

tart
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/var/nix/builds/nix-7169-2422668543/ in /nix/store/6d64bjhf4hqbjz3875lpra7412q9glp4-tart-2.33.0...
patching script interpreter paths in /nix/store/6d64bjhf4hqbjz3875lpra7412q9glp4-tart-2.33.0
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 2.33.0 in the output of the command /nix/store/6d64bjhf4hqbjz3875lpra7412q9glp4-tart-2.33.0/bin/tart --version

Did not find version 2.33.0 in the output of the command /nix/store/6d64bjhf4hqbjz3875lpra7412q9glp4-tart-2.33.0/bin/tart --help
</pre>
