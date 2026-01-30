From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sg-323: add build options
Date: Fri, 30 Jan 2026 13:26:54 +0000
Message-ID: <485228.c3823747545@nixpkgs.nixlore.dev>
In-Reply-To: <485228@nixpkgs.nixlore.dev>
References: <485228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485228#issuecomment-3823747545
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485228`
Commit: [`cb73e5ace6bfbc78e1fd31be9fae2312c95c732e`](https://github.com/NixOS/nixpkgs/commit/cb73e5ace6bfbc78e1fd31be9fae2312c95c732e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cb73e5ace6bfbc78e1fd31be9fae2312c95c732e..pull/485228/head))
Merge: [`fdb3ebbe7fe13d6749c2fbd2abc89c99006cef30`](https://github.com/NixOS/nixpkgs/commit/fdb3ebbe7fe13d6749c2fbd2abc89c99006cef30)

Logs: https://github.com/magnetophon/nixpkgs-review-gha/actions/runs/21516803003

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sg-323

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sg-323

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- sg-323

---

Error logs: `x86_64-darwin`

sg-323
<pre>[ 82%] Building CXX object CMakeFiles/SG323_VST3.dir/libs/JUCE/modules/juce_audio_plugin_client/juce_audio_plugin_client_AAX.mm.o
[ 84%] Building CXX object CMakeFiles/SG323_VST3.dir/libs/JUCE/modules/juce_audio_plugin_client/juce_audio_plugin_client_AU_1.mm.o
[ 86%] Building CXX object CMakeFiles/SG323_VST3.dir/libs/JUCE/modules/juce_audio_plugin_client/juce_audio_plugin_client_AU_2.mm.o
[ 88%] Building CXX object CMakeFiles/SG323_VST3.dir/libs/JUCE/modules/juce_audio_plugin_client/juce_audio_plugin_client_AUv3.mm.o
[ 91%] Building CXX object CMakeFiles/SG323_VST3.dir/libs/JUCE/modules/juce_audio_plugin_client/juce_audio_plugin_client_LV2.mm.o
[ 93%] Building CXX object CMakeFiles/SG323_VST3.dir/libs/JUCE/modules/juce_audio_plugin_client/juce_audio_plugin_client_VST2.mm.o
[ 95%] Building CXX object CMakeFiles/SG323_VST3.dir/libs/JUCE/modules/juce_audio_plugin_client/juce_audio_plugin_client_VST3.mm.o
[ 97%] Linking CXX CFBundle shared module SG323_artefacts/Release/CLAP/SG-323.clap/Contents/MacOS/SG-323
[100%] Linking CXX CFBundle shared module SG323_artefacts/Release/VST3/SG-323.vst3/Contents/MacOS/SG-323
[100%] Built target SG323_CLAP
error: tool &#x27;codesign&#x27; not found
-- Replacing invalid signature with ad-hoc signature
error: tool &#x27;codesign&#x27; not found
removing moduleinfo.json
creating /nix/build/nix-11754-275416420/source/build/SG323_artefacts/Release/VST3/SG-323.vst3
[100%] Built target SG323_VST3
buildPhase completed in 3 minutes 59 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
cp: cannot stat &#x27;SG323_artefacts/Release/AU/SG-323.component&#x27;: No such file or directory</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- sg-323

---

Error logs: `aarch64-darwin`

sg-323
<pre>[ 82%] Building CXX object CMakeFiles/SG323_VST3.dir/libs/JUCE/modules/juce_audio_plugin_client/juce_audio_plugin_client_AAX.mm.o
[ 84%] Building CXX object CMakeFiles/SG323_VST3.dir/libs/JUCE/modules/juce_audio_plugin_client/juce_audio_plugin_client_AU_1.mm.o
[ 86%] Building CXX object CMakeFiles/SG323_VST3.dir/libs/JUCE/modules/juce_audio_plugin_client/juce_audio_plugin_client_AU_2.mm.o
[ 88%] Building CXX object CMakeFiles/SG323_VST3.dir/libs/JUCE/modules/juce_audio_plugin_client/juce_audio_plugin_client_AUv3.mm.o
[ 91%] Building CXX object CMakeFiles/SG323_VST3.dir/libs/JUCE/modules/juce_audio_plugin_client/juce_audio_plugin_client_LV2.mm.o
[ 93%] Building CXX object CMakeFiles/SG323_VST3.dir/libs/JUCE/modules/juce_audio_plugin_client/juce_audio_plugin_client_VST2.mm.o
[ 95%] Building CXX object CMakeFiles/SG323_VST3.dir/libs/JUCE/modules/juce_audio_plugin_client/juce_audio_plugin_client_VST3.mm.o
[ 97%] Linking CXX CFBundle shared module SG323_artefacts/Release/CLAP/SG-323.clap/Contents/MacOS/SG-323
[100%] Linking CXX CFBundle shared module SG323_artefacts/Release/VST3/SG-323.vst3/Contents/MacOS/SG-323
[100%] Built target SG323_CLAP
error: tool &#x27;codesign&#x27; not found
-- Replacing invalid signature with ad-hoc signature
error: tool &#x27;codesign&#x27; not found
removing moduleinfo.json
creating /nix/build/nix-8193-1219783336/source/build/SG323_artefacts/Release/VST3/SG-323.vst3
[100%] Built target SG323_VST3
buildPhase completed in 2 minutes 4 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
cp: cannot stat &#x27;SG323_artefacts/Release/AU/SG-323.component&#x27;: No such file or directory</pre>
