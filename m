From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] radare2: 6.1.2 -> 6.1.4 , add updateScript, versionCheckHook
Date: Tue, 21 Apr 2026 10:54:06 +0000
Message-ID: <511014.c4287963455@nixpkgs.nixlore.dev>
In-Reply-To: <511014@nixpkgs.nixlore.dev>
References: <511014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511014#issuecomment-4287963455
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511014`
Commit: `bbe17f8b7529c3dc7bfe8811bb9b81910d0843f9`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- iaito

  :white_check_mark: 13 packages built:

- apkleaks
- apkleaks.dist
- diffoscope
- diffoscope.dist
- diffoscope.man
- jadx
- python313Packages.r2pipe
- python313Packages.r2pipe.dist
- python314Packages.r2pipe
- python314Packages.r2pipe.dist
- quark-engine
- quark-engine.dist
- radare2

---

Error logs: `x86_64-linux`

iaito
<pre>install -d /nix/store/f07hph00nw8pgyanafqnzpi599wsv221-iaito-6.1.4/share/iaito/translations
install -m 644 */*.qm /nix/store/f07hph00nw8pgyanafqnzpi599wsv221-iaito-6.1.4/share/iaito/translations/
/build/main/src/build
Running phase: qtOwnPathsHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qtOwnPathsHook&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
wrapping Qt applications in /nix/store/f07hph00nw8pgyanafqnzpi599wsv221-iaito-6.1.4/bin /nix/store/f07hph00nw8pgyanafqnzpi599wsv221-iaito-6.1.4/sbin /nix/store/f07hph00nw8pgyanafqnzpi599wsv221-iaito-6.1.4/libexec /nix/store/f07hph00nw8pgyanafqnzpi599wsv221-iaito-6.1.4/Applications
wrapping /nix/store/f07hph00nw8pgyanafqnzpi599wsv221-iaito-6.1.4/bin/iaito
shrinking RPATHs of ELF executables and libraries in /nix/store/f07hph00nw8pgyanafqnzpi599wsv221-iaito-6.1.4
shrinking /nix/store/f07hph00nw8pgyanafqnzpi599wsv221-iaito-6.1.4/bin/iaito
shrinking /nix/store/f07hph00nw8pgyanafqnzpi599wsv221-iaito-6.1.4/bin/.iaito-wrapped
checking for references to /build/ in /nix/store/f07hph00nw8pgyanafqnzpi599wsv221-iaito-6.1.4...
patching script interpreter paths in /nix/store/f07hph00nw8pgyanafqnzpi599wsv221-iaito-6.1.4
stripping (with command strip and flags -S -p) in  /nix/store/f07hph00nw8pgyanafqnzpi599wsv221-iaito-6.1.4/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 6.1.4 in the output of the command /nix/store/f07hph00nw8pgyanafqnzpi599wsv221-iaito-6.1.4/bin/iaito -v
</pre>
