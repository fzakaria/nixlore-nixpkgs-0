From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust2jackrust: 2.83.1 -> 2.85.5
Date: Fri, 20 Mar 2026 22:19:52 +0000
Message-ID: <501754.c4101236662@nixpkgs.nixlore.dev>
In-Reply-To: <501754@nixpkgs.nixlore.dev>
References: <501754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501754#issuecomment-4101236662
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501754`
Commit: [`8a935cd930ba435ce56fd7b9664ba5f95c157eba`](https://github.com/NixOS/nixpkgs/commit/8a935cd930ba435ce56fd7b9664ba5f95c157eba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8a935cd930ba435ce56fd7b9664ba5f95c157eba..pull/501754/head))
Merge: [`d797df0d900b66a53ce3cbca06a1b1428a8cfa46`](https://github.com/NixOS/nixpkgs/commit/d797df0d900b66a53ce3cbca06a1b1428a8cfa46)

Logs: https://github.com/magnetophon/nixpkgs-review-gha/actions/runs/23362840077

---
### `x86_64-linux`

  :white_check_mark: 28 packages built:

- faust (faust2)
- faust-physicalmodeling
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
- faust2sndfile
- faustlive
- kapitonov-plugins-pack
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
- moospace
- open-music-kontrollers.mephisto
- tambura

---
### `aarch64-linux`

  :white_check_mark: 27 packages built:

- faust (faust2)
- faust-physicalmodeling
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
- faust2sndfile
- faustlive
- kapitonov-plugins-pack
- magnetophonDSP.CharacterCompressor
- magnetophonDSP.CompBus
- magnetophonDSP.ConstantDetuneChorus
- magnetophonDSP.LazyLimiter
- magnetophonDSP.MBdistortion
- magnetophonDSP.RhythmDelay
- magnetophonDSP.faustCompressors
- magnetophonDSP.pluginUtils
- magnetophonDSP.shelfMultiBand
- moospace
- open-music-kontrollers.mephisto
- tambura

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- faust2jackrust
- faust2ladspa
- faust2lv2
- faust2sndfile

  :white_check_mark: 2 packages built:

- faust (faust2)
- faust2firefox

---

Error logs: `x86_64-darwin`

faust2jackrust
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/imccfkqc43rnzymzgw9gciidd5kaq9bl-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-15917-2856015970/ in /nix/store/z8j7ws3ksj708c4znlm74dy46wv384f4-faust2jackrust-2.85.5...
patching script interpreter paths in /nix/store/z8j7ws3ksj708c4znlm74dy46wv384f4-faust2jackrust-2.85.5
/nix/store/z8j7ws3ksj708c4znlm74dy46wv384f4-faust2jackrust-2.85.5/bin/faust2jackrust: interpreter directive changed from &quot;#! /usr/bin/env bash&quot; to &quot;/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash&quot;
stripping (with command strip and flags -S) in  /nix/store/z8j7ws3ksj708c4znlm74dy46wv384f4-faust2jackrust-2.85.5/bin</pre>

faust2ladspa
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/imccfkqc43rnzymzgw9gciidd5kaq9bl-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-15917-2856015971/ in /nix/store/cj9sdf9gh715lyph1drlnrjqaj98hfrj-faust2ladspa-2.85.5...
patching script interpreter paths in /nix/store/cj9sdf9gh715lyph1drlnrjqaj98hfrj-faust2ladspa-2.85.5
/nix/store/cj9sdf9gh715lyph1drlnrjqaj98hfrj-faust2ladspa-2.85.5/bin/faust2ladspa: interpreter directive changed from &quot;#! /bin/bash -e&quot; to &quot;/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash -e&quot;
stripping (with command strip and flags -S) in  /nix/store/cj9sdf9gh715lyph1drlnrjqaj98hfrj-faust2ladspa-2.85.5/bin</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- faust2jackrust
- faust2ladspa
- faust2lv2
- faust2sndfile

  :white_check_mark: 2 packages built:

- faust (faust2)
- faust2firefox

---

Error logs: `aarch64-darwin`

faust2jackrust
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/imccfkqc43rnzymzgw9gciidd5kaq9bl-source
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
checking for references to /nix/build/nix-11063-2947206055/ in /nix/store/c6npxnairf3dmik23p4r29gixv3lspxn-faust2jackrust-2.85.5...
patching script interpreter paths in /nix/store/c6npxnairf3dmik23p4r29gixv3lspxn-faust2jackrust-2.85.5
/nix/store/c6npxnairf3dmik23p4r29gixv3lspxn-faust2jackrust-2.85.5/bin/faust2jackrust: interpreter directive changed from &quot;#! /usr/bin/env bash&quot; to &quot;/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash&quot;</pre>

faust2ladspa
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/imccfkqc43rnzymzgw9gciidd5kaq9bl-source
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
checking for references to /nix/build/nix-11063-2947206056/ in /nix/store/z9fw8hd18rqv7382qw2vcrg0sgs0nz4b-faust2ladspa-2.85.5...
patching script interpreter paths in /nix/store/z9fw8hd18rqv7382qw2vcrg0sgs0nz4b-faust2ladspa-2.85.5
/nix/store/z9fw8hd18rqv7382qw2vcrg0sgs0nz4b-faust2ladspa-2.85.5/bin/faust2ladspa: interpreter directive changed from &quot;#! /bin/bash -e&quot; to &quot;/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash -e&quot;</pre>
