From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] faust2: 2.81.10 -> 2.83.1, unpin LLVM
Date: Thu, 18 Dec 2025 10:05:39 +0000
Message-ID: <471911.c3669475766@nixpkgs.nixlore.dev>
In-Reply-To: <471911@nixpkgs.nixlore.dev>
References: <471911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471911#issuecomment-3669475766
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471911`
Commit: [`86754ccfd667a6561052725ae76d2d5ffe3f2b32`](https://github.com/NixOS/nixpkgs/commit/86754ccfd667a6561052725ae76d2d5ffe3f2b32) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/86754ccfd667a6561052725ae76d2d5ffe3f2b32..pull/471911/head))
Merge: [`321e765278f1cc8bc5a1298b8c4b17cdca2f2093`](https://github.com/NixOS/nixpkgs/commit/321e765278f1cc8bc5a1298b8c4b17cdca2f2093)

Logs: https://github.com/magnetophon/nixpkgs-review-gha/actions/runs/20331650355

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- csound-qt

  :x: 29 packages failed to build:

- faust (faust2)
- faust2alqt
- faust2alsa
- faust2csound
- faust2firefox
- faust2jack
- faust2jackrust
- faust2jaqt
- faust2ladspa
- faust2lv2
- faust2sc
- faustPhysicalModeling
- faustlive
- guitarix
- kapitonov-plugins-pack
- liquidwar
- magnetophonDSP.CharacterCompressor
- magnetophonDSP.CompBus
- magnetophonDSP.ConstantDetuneChorus
- magnetophonDSP.LazyLimiter
- magnetophonDSP.MBdistortion
- magnetophonDSP.RhythmDelay
- magnetophonDSP.VoiceOfFaust
- magnetophonDSP.faustCompressors
- magnetophonDSP.pluginUtils
- magnetophonDSP.shelfMultiBand
- mooSpace
- open-music-kontrollers.mephisto
- tambura

  :white_check_mark: 22 packages built:

- csound
- cyclone
- foxdot (python313Packages.foxdot)
- foxdot.dist (python313Packages.foxdot.dist)
- gem
- helmholtz
- maxlib
- mrpeach
- pd-else
- puredata
- puremapping
- python314Packages.foxdot
- python314Packages.foxdot.dist
- solfege
- sonic-pi
- supercollider
- supercollider-with-plugins
- supercollider-with-sc3-plugins
- supercolliderPlugins.sc3-plugins
- supercollider_scel
- timbreid
- zexy

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- csound-qt

  :x: 28 packages failed to build:

- faust (faust2)
- faust2alqt
- faust2alsa
- faust2csound
- faust2firefox
- faust2jack
- faust2jackrust
- faust2jaqt
- faust2ladspa
- faust2lv2
- faust2sc
- faustPhysicalModeling
- faustlive
- guitarix
- kapitonov-plugins-pack
- liquidwar
- magnetophonDSP.CharacterCompressor
- magnetophonDSP.CompBus
- magnetophonDSP.ConstantDetuneChorus
- magnetophonDSP.LazyLimiter
- magnetophonDSP.MBdistortion
- magnetophonDSP.RhythmDelay
- magnetophonDSP.faustCompressors
- magnetophonDSP.pluginUtils
- magnetophonDSP.shelfMultiBand
- mooSpace
- open-music-kontrollers.mephisto
- tambura

  :white_check_mark: 21 packages built:

- csound
- cyclone
- foxdot (python313Packages.foxdot)
- foxdot.dist (python313Packages.foxdot.dist)
- gem
- maxlib
- mrpeach
- pd-else
- puredata
- puremapping
- python314Packages.foxdot
- python314Packages.foxdot.dist
- solfege
- sonic-pi
- supercollider
- supercollider-with-plugins
- supercollider-with-sc3-plugins
- supercolliderPlugins.sc3-plugins
- supercollider_scel
- timbreid
- zexy

---
### `x86_64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- faust (faust2)
- faust2firefox
- faust2jackrust
- faust2ladspa
- faust2lv2
- puredata

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- faust2jackrust
- faust2ladspa
- faust2lv2
- puredata

  :white_check_mark: 2 packages built:

- faust (faust2)
- faust2firefox

---

Error logs: `aarch64-darwin`

faust2jackrust
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/y4x5vgla1jzfjv5cvkx50j0j9gfm3xyi-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Updating Autotools / GNU config script to a newer upstream version: ./tools/faust2pd/config.guess
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-12603-3678016159/ in /nix/store/3685hfjrzh20x8xi7ndfkjjpm3wqh525-faust2jackrust-2.83.1...
patching script interpreter paths in /nix/store/3685hfjrzh20x8xi7ndfkjjpm3wqh525-faust2jackrust-2.83.1
/nix/store/3685hfjrzh20x8xi7ndfkjjpm3wqh525-faust2jackrust-2.83.1/bin/faust2jackrust: interpreter directive changed from &quot;#! /bin/bash -e&quot; to &quot;/nix/store/yi3x6xpilh0bq0bgb61imy6gpv8b1la4-bash-5.3p3/bin/bash -e&quot;</pre>

faust2ladspa
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/y4x5vgla1jzfjv5cvkx50j0j9gfm3xyi-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Updating Autotools / GNU config script to a newer upstream version: ./tools/faust2pd/config.guess
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-12603-3678016160/ in /nix/store/rjppsj6pxhzcc617rszl90ig0q4jn3ja-faust2ladspa-2.83.1...</pre>

puredata
<pre>      |
d_soundfile.c:218:18: error: &#x27;strnlen&#x27; is only available on macOS 10.7 or newer [-Werror,-Wunguarded-availability]
  218 |     size_t len = strnlen(filename, size);
      |                  ^~~~~~~
/nix/store/1b9inc48934yzc0m2w8j9sbva9svqhfy-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/string.h:133:10: note: &#x27;strnlen&#x27; has been marked as being introduced in macOS 10.7 here, but the deployment target is macOS 10.6.0
  133 | size_t   strnlen(const char *__s1, size_t __n) __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_4_3);
      |          ^
d_soundfile.c:218:18: note: enclose &#x27;strnlen&#x27; in a __builtin_available check to silence this warning
  218 |     size_t len = strnlen(filename, size);
      |                  ^~~~~~~
  219 |     if (len + 4 &gt;= size)
  220 |         return 0;
  221 |     strcpy(filename + len, &quot;.txt&quot;);
      |
2 errors generated.
make[2]: *** [Makefile:2394: pd-d_soundfile.o] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-12603-3678016155/pd-0.55-2/src&#x27;
make[1]: *** [Makefile:544: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-12603-3678016155/pd-0.55-2&#x27;
make: *** [Makefile:447: all] Error 2</pre>
