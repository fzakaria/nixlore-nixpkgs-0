From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-plugins: 1.2.27 -> 1.2.29
Date: Wed, 01 Apr 2026 18:33:03 +0000
Message-ID: <505635.c4172149084@nixpkgs.nixlore.dev>
In-Reply-To: <505635@nixpkgs.nixlore.dev>
References: <505635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505635#issuecomment-4172149084
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 505635`
Commit: [`94d2a37b2a6e638f61a24a5ddf6fb172d298076b`](https://github.com/NixOS/nixpkgs/commit/94d2a37b2a6e638f61a24a5ddf6fb172d298076b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/94d2a37b2a6e638f61a24a5ddf6fb172d298076b..pull/505635/head))
Merge: [`232cfe8d628f28e0fbbfe26d0a666ba090b9d887`](https://github.com/NixOS/nixpkgs/commit/232cfe8d628f28e0fbbfe26d0a666ba090b9d887)

Logs: https://github.com/magnetophon/nixpkgs-review-gha/actions/runs/23863624632

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pulseeffects-legacy

  :white_check_mark: 6 packages built:

- easyeffects
- easyeffects.debug
- gnomeExtensions.easyeffects-preset-selector
- lsp-plugins
- lsp-plugins.dev
- lsp-plugins.doc

---

Error logs: `x86_64-linux`

pulseeffects-legacy
<pre>      |                     ^~~~~
../src/pulse_info_ui.cpp:187:12: error: &#x27;pipe_stream&#x27; was not declared in this scope; did you mean &#x27;pa_stream&#x27;?
  187 |     while (pipe_stream &amp;&amp; std::getline(pipe_stream, line) &amp;&amp; !line.empty()) {
      |            ^~~~~~~~~~~
      |            pa_stream
../src/pulse_info_ui.cpp: In member function &#x27;void PulseInfoUi::get_resamplers()&#x27;:
../src/pulse_info_ui.cpp:234:21: error: &#x27;ipstream&#x27; is not a member of &#x27;boost::process&#x27;
  234 |     boost::process::ipstream pipe_stream;
      |                     ^~~~~~~~
../src/pulse_info_ui.cpp:235:21: error: &#x27;child&#x27; is not a member of &#x27;boost::process&#x27;
  235 |     boost::process::child c(command, boost::process::std_out &gt; pipe_stream);
      |                     ^~~~~
../src/pulse_info_ui.cpp:239:12: error: &#x27;pipe_stream&#x27; was not declared in this scope; did you mean &#x27;pa_stream&#x27;?
  239 |     while (pipe_stream &amp;&amp; std::getline(pipe_stream, line) &amp;&amp; !line.empty()) {
      |            ^~~~~~~~~~~
      |            pa_stream
[21/136] Compiling C++ object src/pulseeffects.p/sink_input_effects.cpp.o
[22/136] Compiling C++ object src/pulseeffects.p/source_output_effects_ui.cpp.o
[23/136] Compiling C++ object src/pulseeffects.p/sink_input_effects_ui.cpp.o
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pulseeffects-legacy

  :white_check_mark: 6 packages built:

- easyeffects
- easyeffects.debug
- gnomeExtensions.easyeffects-preset-selector
- lsp-plugins
- lsp-plugins.dev
- lsp-plugins.doc

---

Error logs: `aarch64-linux`

pulseeffects-legacy
<pre>      |                     ^~~~~
../src/pulse_info_ui.cpp:187:12: error: &#x27;pipe_stream&#x27; was not declared in this scope; did you mean &#x27;pa_stream&#x27;?
  187 |     while (pipe_stream &amp;&amp; std::getline(pipe_stream, line) &amp;&amp; !line.empty()) {
      |            ^~~~~~~~~~~
      |            pa_stream
../src/pulse_info_ui.cpp: In member function &#x27;void PulseInfoUi::get_resamplers()&#x27;:
../src/pulse_info_ui.cpp:234:21: error: &#x27;ipstream&#x27; is not a member of &#x27;boost::process&#x27;
  234 |     boost::process::ipstream pipe_stream;
      |                     ^~~~~~~~
../src/pulse_info_ui.cpp:235:21: error: &#x27;child&#x27; is not a member of &#x27;boost::process&#x27;
  235 |     boost::process::child c(command, boost::process::std_out &gt; pipe_stream);
      |                     ^~~~~
../src/pulse_info_ui.cpp:239:12: error: &#x27;pipe_stream&#x27; was not declared in this scope; did you mean &#x27;pa_stream&#x27;?
  239 |     while (pipe_stream &amp;&amp; std::getline(pipe_stream, line) &amp;&amp; !line.empty()) {
      |            ^~~~~~~~~~~
      |            pa_stream
[21/136] Compiling C++ object src/pulseeffects.p/sink_input_effects.cpp.o
[22/136] Compiling C++ object src/pulseeffects.p/source_output_effects_ui.cpp.o
[23/136] Compiling C++ object src/pulseeffects.p/sink_input_effects_ui.cpp.o
ninja: build stopped: subcommand failed.</pre>
