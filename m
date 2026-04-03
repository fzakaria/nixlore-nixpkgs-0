From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyeffects: 8.1.6 -> 8.1.8
Date: Fri, 03 Apr 2026 15:13:14 +0000
Message-ID: <506206.c4183891107@nixpkgs.nixlore.dev>
In-Reply-To: <506206@nixpkgs.nixlore.dev>
References: <506206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506206#issuecomment-4183891107
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506206`
Commit: `2768938886693eb73402c4d6f31571d3911d8472`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- easyeffects
- easyeffects.debug
- gnomeExtensions.easyeffects-preset-selector

---

Error logs: `x86_64-linux`

easyeffects
<pre>	???:0
Please submit a full bug report, with preprocessed source (by using -freport-bug).
Please include the complete backtrace with any bug report.
See &lt;https://gcc.gnu.org/bugs/&gt; for instructions.
[522/627] Building CXX object src/CMakeFiles/easyeffects.dir/autostart.cpp.o
[523/627] Building CXX object src/CMakeFiles/easyeffects.dir/autogain.cpp.o
[524/627] Building CXX object src/CMakeFiles/easyeffects.dir/command_line_parser.cpp.o
[525/627] Building CXX object src/CMakeFiles/easyeffects.dir/convolver_kernel_fft.cpp.o
[526/627] Building CXX object src/CMakeFiles/easyeffects.dir/bass_enhancer.cpp.o
[527/627] Building CXX object src/CMakeFiles/easyeffects.dir/bass_loudness.cpp.o
[528/627] Building CXX object src/CMakeFiles/easyeffects.dir/autogain_preset.cpp.o
[529/627] Building CXX object src/CMakeFiles/easyeffects.dir/bass_enhancer_preset.cpp.o
[530/627] Building CXX object src/CMakeFiles/easyeffects.dir/bass_loudness_preset.cpp.o
[531/627] Building CXX object src/CMakeFiles/easyeffects.dir/convolver_zita.cpp.o
[532/627] Building CXX object src/CMakeFiles/easyeffects.dir/convolver.cpp.o
[533/627] Building CXX object src/CMakeFiles/easyeffects.dir/convolver_preset.cpp.o
[534/627] Building CXX object src/CMakeFiles/easyeffects.dir/compressor.cpp.o
[535/627] Building CXX object src/CMakeFiles/easyeffects.dir/convolver_kernel_manager.cpp.o
[536/627] Building CXX object src/CMakeFiles/easyeffects.dir/easyeffects_autogen/mocs_compilation.cpp.o
ninja: build stopped: subcommand failed.</pre>
