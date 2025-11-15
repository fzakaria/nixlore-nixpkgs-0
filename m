From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: remove git build dependency
Date: Sat, 15 Nov 2025 23:15:33 +0000
Message-ID: <462056.c3537057709@nixpkgs.nixlore.dev>
In-Reply-To: <462056@nixpkgs.nixlore.dev>
References: <462056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462056#issuecomment-3537057709
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 462056`
Commit: `4d01fc544b7d4313ebd9758a3dc83630f39ab064`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- llama-cpp
- llama-cpp-rocm
- llama-cpp-vulkan
- ramalama
- ramalama.dist
- tabby

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- llama-cpp
- llama-cpp-vulkan
- ramalama
- ramalama.dist
- tabby

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- llama-cpp
- llama-cpp-vulkan
- ramalama
- ramalama.dist

---
### `aarch64-darwin`

  :x: 5 packages failed to build:

- llama-cpp
- llama-cpp-vulkan
- ramalama
- ramalama.dist
- tabby

---

Error logs: `x86_64-darwin`

llama-cpp
<pre>[160/220] Building CXX object tools/mtmd/CMakeFiles/mtmd.dir/mtmd.cpp.o
[161/220] Building CXX object tools/mtmd/CMakeFiles/mtmd.dir/clip.cpp.o
[162/220] Building CXX object common/CMakeFiles/common.dir/chat-parser.cpp.o
[163/220] Building CXX object common/CMakeFiles/common.dir/common.cpp.o
[164/220] Building CXX object tools/mtmd/CMakeFiles/mtmd.dir/mtmd-helper.cpp.o
[165/220] Building CXX object common/CMakeFiles/common.dir/arg.cpp.o
[166/220] Building CXX object common/CMakeFiles/common.dir/chat.cpp.o
In file included from /nix/var/nix/builds/nix-20680-2299232505/source/common/chat.cpp:9:
In file included from /nix/var/nix/builds/nix-20680-2299232505/source/common/../vendor/minja/chat-template.hpp:11:
/nix/var/nix/builds/nix-20680-2299232505/source/common/../vendor/minja/minja.hpp:956:10: warning: function &#x27;do_render&#x27; could be declared with attribute &#x27;noreturn&#x27; [-Wmissing-noreturn]
  956 |     void do_render(std::ostringstream &amp;, const std::shared_ptr&lt;Context&gt; &amp;) const override {
      |          ^
/nix/var/nix/builds/nix-20680-2299232505/source/common/../vendor/minja/minja.hpp:1234:11: warning: function &#x27;do_evaluate&#x27; could be declared with attribute &#x27;noreturn&#x27; [-Wmissing-noreturn]
 1234 |     Value do_evaluate(const std::shared_ptr&lt;Context&gt; &amp;) const override {
      |           ^
/nix/var/nix/builds/nix-20680-2299232505/source/common/../vendor/minja/minja.hpp:2736:84: warning: function &#x27;operator()&#x27; could be declared with attribute &#x27;noreturn&#x27; [-Wmissing-noreturn]
 2736 |   globals.set(&quot;raise_exception&quot;, simple_function(&quot;raise_exception&quot;, { &quot;message&quot; }, [](const std::shared_ptr&lt;Context&gt; &amp;, Value &amp; args) -&gt; Value {
      |                                                                                    ^
3 warnings generated.
ninja: build stopped: subcommand failed.</pre>

llama-cpp-vulkan
<pre>[438/470] Building CXX object tools/quantize/CMakeFiles/llama-quantize.dir/quantize.cpp.o
[439/470] Building CXX object tools/tokenize/CMakeFiles/llama-tokenize.dir/tokenize.cpp.o
[440/470] Building CXX object tools/perplexity/CMakeFiles/llama-perplexity.dir/perplexity.cpp.o
[441/470] Building CXX object tools/imatrix/CMakeFiles/llama-imatrix.dir/imatrix.cpp.o
[442/470] Building CXX object tools/run/CMakeFiles/llama-run.dir/run.cpp.o
[443/470] Building CXX object tools/llama-bench/CMakeFiles/llama-bench.dir/llama-bench.cpp.o
[444/470] Building CXX object common/CMakeFiles/common.dir/chat.cpp.o
In file included from /nix/var/nix/builds/nix-20638-1979750386/source/common/chat.cpp:9:
In file included from /nix/var/nix/builds/nix-20638-1979750386/source/common/../vendor/minja/chat-template.hpp:11:
/nix/var/nix/builds/nix-20638-1979750386/source/common/../vendor/minja/minja.hpp:956:10: warning: function &#x27;do_render&#x27; could be declared with attribute &#x27;noreturn&#x27; [-Wmissing-noreturn]
  956 |     void do_render(std::ostringstream &amp;, const std::shared_ptr&lt;Context&gt; &amp;) const override {
      |          ^
/nix/var/nix/builds/nix-20638-1979750386/source/common/../vendor/minja/minja.hpp:1234:11: warning: function &#x27;do_evaluate&#x27; could be declared with attribute &#x27;noreturn&#x27; [-Wmissing-noreturn]
 1234 |     Value do_evaluate(const std::shared_ptr&lt;Context&gt; &amp;) const override {
      |           ^
/nix/var/nix/builds/nix-20638-1979750386/source/common/../vendor/minja/minja.hpp:2736:84: warning: function &#x27;operator()&#x27; could be declared with attribute &#x27;noreturn&#x27; [-Wmissing-noreturn]
 2736 |   globals.set(&quot;raise_exception&quot;, simple_function(&quot;raise_exception&quot;, { &quot;message&quot; }, [](const std::shared_ptr&lt;Context&gt; &amp;, Value &amp; args) -&gt; Value {
      |                                                                                    ^
3 warnings generated.
ninja: build stopped: subcommand failed.</pre>

---

Error logs: `aarch64-darwin`

llama-cpp
<pre>[150/227] Building CXX object src/CMakeFiles/llama.dir/models/rwkv7-base.cpp.o
[151/227] Building CXX object src/CMakeFiles/llama.dir/models/rwkv7.cpp.o
[152/227] Building CXX object src/CMakeFiles/llama.dir/models/seed-oss.cpp.o
[153/227] Building CXX object src/CMakeFiles/llama.dir/models/smallthinker.cpp.o
[154/227] Building CXX object src/CMakeFiles/llama.dir/models/smollm3.cpp.o
[155/227] Building CXX object src/CMakeFiles/llama.dir/models/stablelm.cpp.o
[156/227] Building CXX object src/CMakeFiles/llama.dir/models/starcoder.cpp.o
[157/227] Building CXX object src/CMakeFiles/llama.dir/models/starcoder2.cpp.o
[158/227] Building CXX object src/CMakeFiles/llama.dir/models/t5-dec.cpp.o
[159/227] Building CXX object src/CMakeFiles/llama.dir/models/t5-enc.cpp.o
[160/227] Building CXX object src/CMakeFiles/llama.dir/models/wavtokenizer-dec.cpp.o
[161/227] Building CXX object src/CMakeFiles/llama.dir/models/xverse.cpp.o
[162/227] Building CXX object src/CMakeFiles/llama.dir/models/graph-context-mamba.cpp.o
[163/227] Linking CXX shared library bin/libllama.0.0.7062.dylib
FAILED: [code=1] bin/libllama.0.0.7062.dylib
: &amp;&amp; /nix/store/b0pmskfnq9b3vfqqn2zr0kfp3lj17zaw-clang-wrapper-21.1.2/bin/clang++ -O3 -DNDEBUG -arch arm64 -isysroot /nix/store/rrjy7x4jpxp92gs1prpbg79ng0mcl5hj-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=14.0 -dynamiclib -Wl,-headerpad_max_install_names -current_version 0.0.7062 -o bin/libllama.0.0.7062.dylib -install_name @rpath/libllama.0.dylib src/CMakeFiles/llama.dir/llama.cpp.o src/CMakeFiles/llama.dir/llama-adapter.cpp.o src/CMakeFiles/llama.dir/llama-arch.cpp.o src/CMakeFiles/llama.dir/llama-batch.cpp.o src/CMakeFiles/llama.dir/llama-chat.cpp.o src/CMakeFiles/llama.dir/llama-context.cpp.o src/CMakeFiles/llama.dir/llama-cparams.cpp.o src/CMakeFiles/llama.dir/llama-grammar.cpp.o src/CMakeFiles/llama.dir/llama-graph.cpp.o src/CMakeFiles/llama.dir/llama-hparams.cpp.o src/CMakeFiles/llama.dir/llama-impl.cpp.o src/CMakeFiles/llama.dir/llama-io.cpp.o src/CMakeFiles/llama.dir/llama-kv-cache.cpp.o src/CMakeFiles/llama.dir/llama-kv-cache-iswa.cpp.o src/CMakeFiles/llama.dir/llama-memory.cpp.o src/CMakeFiles/llama.dir/llama-memory-hybrid.cpp.o src/CMakeFiles/llama.dir/llama-memory-recurrent.cpp.o src/CMakeFiles/llama.dir/llama-mmap.cpp.o src/CMakeFiles/llama.dir/llama-model-loader.cpp.o src/CMakeFiles/llama.dir/llama-model-saver.cpp.o src/CMakeFiles/llama.dir/llama-model.cpp.o src/CMakeFiles/llama.dir/llama-quant.cpp.o src/CMakeFiles/llama.dir/llama-sampling.cpp.o src/CMakeFiles/llama.dir/llama-vocab.cpp.o src/CMakeFiles/llama.dir/unicode-data.cpp.o src/CMakeFiles/llama.dir/unicode.cpp.o src/CMakeFiles/llama.dir/models/afmoe.cpp.o src/CMakeFiles/llama.dir/models/apertus.cpp.o src/CMakeFiles/llama.dir/models/arcee.cpp.o src/CMakeFiles/llama.dir/models/arctic.cpp.o src/CMakeFiles/llama.dir/models/arwkv7.cpp.o src/CMakeFiles/llama.dir/models/baichuan.cpp.o src/CMakeFiles/llama.dir/models/bailingmoe.cpp.o src/CMakeFiles/llama.dir/models/bailingmoe2.cpp.o src/CMakeFiles/llama.dir/models/bert.cpp.o src/CMakeFiles/llama.dir/models/bitnet.cpp.o src/CMakeFiles/llama.dir/models/bloom.cpp.o src/CMakeFiles/llama.dir/models/chameleon.cpp.o src/CMakeFiles/llama.dir/models/chatglm.cpp.o src/CMakeFiles/llama.dir/models/codeshell.cpp.o src/CMakeFiles/llama.dir/models/cogvlm.cpp.o src/CMakeFiles/llama.dir/models/cohere2-iswa.cpp.o src/CMakeFiles/llama.dir/models/command-r.cpp.o src/CMakeFiles/llama.dir/models/dbrx.cpp.o src/CMakeFiles/llama.dir/models/deci.cpp.o src/CMakeFiles/llama.dir/models/deepseek.cpp.o src/CMakeFiles/llama.dir/models/deepseek2.cpp.o src/CMakeFiles/llama.dir/models/dots1.cpp.o src/CMakeFiles/llama.dir/models/dream.cpp.o src/CMakeFiles/llama.dir/models/ernie4-5-moe.cpp.o src/CMakeFiles/llama.dir/models/ernie4-5.cpp.o src/CMakeFiles/llama.dir/models/exaone.cpp.o src/CMakeFiles/llama.dir/models/exaone4.cpp.o src/CMakeFiles/llama.dir/models/falcon-h1.cpp.o src/CMakeFiles/llama.dir/models/falcon.cpp.o src/CMakeFiles/llama.dir/models/gemma-embedding.cpp.o src/CMakeFiles/llama.dir/models/gemma.cpp.o src/CMakeFiles/llama.dir/models/gemma2-iswa.cpp.o src/CMakeFiles/llama.dir/models/gemma3-iswa.cpp.o src/CMakeFiles/llama.dir/models/gemma3n-iswa.cpp.o src/CMakeFiles/llama.dir/models/glm4-moe.cpp.o src/CMakeFiles/llama.dir/models/glm4.cpp.o src/CMakeFiles/llama.dir/models/gpt2.cpp.o src/CMakeFiles/llama.dir/models/gptneox.cpp.o src/CMakeFiles/llama.dir/models/granite-hybrid.cpp.o src/CMakeFiles/llama.dir/models/granite.cpp.o src/CMakeFiles/llama.dir/models/grok.cpp.o src/CMakeFiles/llama.dir/models/grovemoe.cpp.o src/CMakeFiles/llama.dir/models/hunyuan-dense.cpp.o src/CMakeFiles/llama.dir/models/hunyuan-moe.cpp.o src/CMakeFiles/llama.dir/models/internlm2.cpp.o src/CMakeFiles/llama.dir/models/jais.cpp.o src/CMakeFiles/llama.dir/models/jamba.cpp.o src/CMakeFiles/llama.dir/models/lfm2.cpp.o src/CMakeFiles/llama.dir/models/llada-moe.cpp.o src/CMakeFiles/llama.dir/models/llada.cpp.o src/CMakeFiles/llama.dir/models/llama-iswa.cpp.o src/CMakeFiles/llama.dir/models/llama.cpp.o src/CMakeFiles/llama.dir/models/mamba.cpp.o src/CMakeFiles/llama.dir/models/minicpm3.cpp.o src/CMakeFiles/llama.dir/models/minimax-m2.cpp.o src/CMakeFiles/llama.dir/models/mpt.cpp.o src/CMakeFiles/llama.dir/models/nemotron-h.cpp.o src/CMakeFiles/llama.dir/models/nemotron.cpp.o src/CMakeFiles/llama.dir/models/neo-bert.cpp.o src/CMakeFiles/llama.dir/models/olmo.cpp.o src/CMakeFiles/llama.dir/models/olmo2.cpp.o src/CMakeFiles/llama.dir/models/olmoe.cpp.o src/CMakeFiles/llama.dir/models/openai-moe-iswa.cpp.o src/CMakeFiles/llama.dir/models/openelm.cpp.o src/CMakeFiles/llama.dir/models/orion.cpp.o src/CMakeFiles/llama.dir/models/pangu-embedded.cpp.o src/CMakeFiles/llama.dir/models/phi2.cpp.o src/CMakeFiles/llama.dir/models/phi3.cpp.o src/CMakeFiles/llama.dir/models/plamo.cpp.o src/CMakeFiles/llama.dir/models/plamo2.cpp.o src/CMakeFiles/llama.dir/models/plm.cpp.o src/CMakeFiles/llama.dir/models/qwen.cpp.o src/CMakeFiles/llama.dir/models/qwen2.cpp.o src/CMakeFiles/llama.dir/models/qwen2moe.cpp.o src/CMakeFiles/llama.dir/models/qwen2vl.cpp.o src/CMakeFiles/llama.dir/models/qwen3.cpp.o src/CMakeFiles/llama.dir/models/qwen3vl.cpp.o src/CMakeFiles/llama.dir/models/qwen3vl-moe.cpp.o src/CMakeFiles/llama.dir/models/qwen3moe.cpp.o src/CMakeFiles/llama.dir/models/refact.cpp.o src/CMakeFiles/llama.dir/models/rwkv6-base.cpp.o src/CMakeFiles/llama.dir/models/rwkv6.cpp.o src/CMakeFiles/llama.dir/models/rwkv6qwen2.cpp.o src/CMakeFiles/llama.dir/models/rwkv7-base.cpp.o src/CMakeFiles/llama.dir/models/rwkv7.cpp.o src/CMakeFiles/llama.dir/models/seed-oss.cpp.o src/CMakeFiles/llama.dir/models/smallthinker.cpp.o src/CMakeFiles/llama.dir/models/smollm3.cpp.o src/CMakeFiles/llama.dir/models/stablelm.cpp.o src/CMakeFiles/llama.dir/models/starcoder.cpp.o src/CMakeFiles/llama.dir/models/starcoder2.cpp.o src/CMakeFiles/llama.dir/models/t5-dec.cpp.o src/CMakeFiles/llama.dir/models/t5-enc.cpp.o src/CMakeFiles/llama.dir/models/wavtokenizer-dec.cpp.o src/CMakeFiles/llama.dir/models/xverse.cpp.o src/CMakeFiles/llama.dir/models/graph-context-mamba.cpp.o  -Wl,-rpath,/nix/var/nix/builds/nix-79980-1882227796/source/build/bin  bin/libggml.0.9.4.dylib  bin/libggml-cpu.0.9.4.dylib  bin/libggml-metal.0.9.4.dylib  bin/libggml-base.0.9.4.dylib &amp;&amp; :
ld: malformed 64-bit a.b.c.d.e version number: 0.0.7062
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
[164/227] Building CXX object tools/mtmd/CMakeFiles/mtmd.dir/mtmd.cpp.o
ninja: build stopped: subcommand failed.</pre>

llama-cpp-vulkan
<pre>[402/480] Building CXX object src/CMakeFiles/llama.dir/models/rwkv7.cpp.o
[403/480] Building CXX object src/CMakeFiles/llama.dir/models/rwkv7-base.cpp.o
[404/480] Building CXX object src/CMakeFiles/llama.dir/models/seed-oss.cpp.o
[405/480] Building CXX object src/CMakeFiles/llama.dir/models/smallthinker.cpp.o
[406/480] Building CXX object src/CMakeFiles/llama.dir/models/smollm3.cpp.o
[407/480] Building CXX object src/CMakeFiles/llama.dir/models/stablelm.cpp.o
[408/480] Building CXX object src/CMakeFiles/llama.dir/models/starcoder.cpp.o
[409/480] Building CXX object src/CMakeFiles/llama.dir/models/starcoder2.cpp.o
[410/480] Building CXX object src/CMakeFiles/llama.dir/models/t5-dec.cpp.o
[411/480] Building CXX object src/CMakeFiles/llama.dir/models/t5-enc.cpp.o
[412/480] Building CXX object src/CMakeFiles/llama.dir/models/wavtokenizer-dec.cpp.o
[413/480] Building CXX object src/CMakeFiles/llama.dir/models/xverse.cpp.o
[414/480] Building CXX object src/CMakeFiles/llama.dir/models/graph-context-mamba.cpp.o
[415/480] Linking CXX shared library bin/libllama.0.0.7062.dylib
FAILED: [code=1] bin/libllama.0.0.7062.dylib
: &amp;&amp; /nix/store/b0pmskfnq9b3vfqqn2zr0kfp3lj17zaw-clang-wrapper-21.1.2/bin/clang++ -O3 -DNDEBUG -arch arm64 -isysroot /nix/store/rrjy7x4jpxp92gs1prpbg79ng0mcl5hj-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=14.0 -dynamiclib -Wl,-headerpad_max_install_names -current_version 0.0.7062 -o bin/libllama.0.0.7062.dylib -install_name @rpath/libllama.0.dylib src/CMakeFiles/llama.dir/llama.cpp.o src/CMakeFiles/llama.dir/llama-adapter.cpp.o src/CMakeFiles/llama.dir/llama-arch.cpp.o src/CMakeFiles/llama.dir/llama-batch.cpp.o src/CMakeFiles/llama.dir/llama-chat.cpp.o src/CMakeFiles/llama.dir/llama-context.cpp.o src/CMakeFiles/llama.dir/llama-cparams.cpp.o src/CMakeFiles/llama.dir/llama-grammar.cpp.o src/CMakeFiles/llama.dir/llama-graph.cpp.o src/CMakeFiles/llama.dir/llama-hparams.cpp.o src/CMakeFiles/llama.dir/llama-impl.cpp.o src/CMakeFiles/llama.dir/llama-io.cpp.o src/CMakeFiles/llama.dir/llama-kv-cache.cpp.o src/CMakeFiles/llama.dir/llama-kv-cache-iswa.cpp.o src/CMakeFiles/llama.dir/llama-memory.cpp.o src/CMakeFiles/llama.dir/llama-memory-hybrid.cpp.o src/CMakeFiles/llama.dir/llama-memory-recurrent.cpp.o src/CMakeFiles/llama.dir/llama-mmap.cpp.o src/CMakeFiles/llama.dir/llama-model-loader.cpp.o src/CMakeFiles/llama.dir/llama-model-saver.cpp.o src/CMakeFiles/llama.dir/llama-model.cpp.o src/CMakeFiles/llama.dir/llama-quant.cpp.o src/CMakeFiles/llama.dir/llama-sampling.cpp.o src/CMakeFiles/llama.dir/llama-vocab.cpp.o src/CMakeFiles/llama.dir/unicode-data.cpp.o src/CMakeFiles/llama.dir/unicode.cpp.o src/CMakeFiles/llama.dir/models/afmoe.cpp.o src/CMakeFiles/llama.dir/models/apertus.cpp.o src/CMakeFiles/llama.dir/models/arcee.cpp.o src/CMakeFiles/llama.dir/models/arctic.cpp.o src/CMakeFiles/llama.dir/models/arwkv7.cpp.o src/CMakeFiles/llama.dir/models/baichuan.cpp.o src/CMakeFiles/llama.dir/models/bailingmoe.cpp.o src/CMakeFiles/llama.dir/models/bailingmoe2.cpp.o src/CMakeFiles/llama.dir/models/bert.cpp.o src/CMakeFiles/llama.dir/models/bitnet.cpp.o src/CMakeFiles/llama.dir/models/bloom.cpp.o src/CMakeFiles/llama.dir/models/chameleon.cpp.o src/CMakeFiles/llama.dir/models/chatglm.cpp.o src/CMakeFiles/llama.dir/models/codeshell.cpp.o src/CMakeFiles/llama.dir/models/cogvlm.cpp.o src/CMakeFiles/llama.dir/models/cohere2-iswa.cpp.o src/CMakeFiles/llama.dir/models/command-r.cpp.o src/CMakeFiles/llama.dir/models/dbrx.cpp.o src/CMakeFiles/llama.dir/models/deci.cpp.o src/CMakeFiles/llama.dir/models/deepseek.cpp.o src/CMakeFiles/llama.dir/models/deepseek2.cpp.o src/CMakeFiles/llama.dir/models/dots1.cpp.o src/CMakeFiles/llama.dir/models/dream.cpp.o src/CMakeFiles/llama.dir/models/ernie4-5-moe.cpp.o src/CMakeFiles/llama.dir/models/ernie4-5.cpp.o src/CMakeFiles/llama.dir/models/exaone.cpp.o src/CMakeFiles/llama.dir/models/exaone4.cpp.o src/CMakeFiles/llama.dir/models/falcon-h1.cpp.o src/CMakeFiles/llama.dir/models/falcon.cpp.o src/CMakeFiles/llama.dir/models/gemma-embedding.cpp.o src/CMakeFiles/llama.dir/models/gemma.cpp.o src/CMakeFiles/llama.dir/models/gemma2-iswa.cpp.o src/CMakeFiles/llama.dir/models/gemma3-iswa.cpp.o src/CMakeFiles/llama.dir/models/gemma3n-iswa.cpp.o src/CMakeFiles/llama.dir/models/glm4-moe.cpp.o src/CMakeFiles/llama.dir/models/glm4.cpp.o src/CMakeFiles/llama.dir/models/gpt2.cpp.o src/CMakeFiles/llama.dir/models/gptneox.cpp.o src/CMakeFiles/llama.dir/models/granite-hybrid.cpp.o src/CMakeFiles/llama.dir/models/granite.cpp.o src/CMakeFiles/llama.dir/models/grok.cpp.o src/CMakeFiles/llama.dir/models/grovemoe.cpp.o src/CMakeFiles/llama.dir/models/hunyuan-dense.cpp.o src/CMakeFiles/llama.dir/models/hunyuan-moe.cpp.o src/CMakeFiles/llama.dir/models/internlm2.cpp.o src/CMakeFiles/llama.dir/models/jais.cpp.o src/CMakeFiles/llama.dir/models/jamba.cpp.o src/CMakeFiles/llama.dir/models/lfm2.cpp.o src/CMakeFiles/llama.dir/models/llada-moe.cpp.o src/CMakeFiles/llama.dir/models/llada.cpp.o src/CMakeFiles/llama.dir/models/llama-iswa.cpp.o src/CMakeFiles/llama.dir/models/llama.cpp.o src/CMakeFiles/llama.dir/models/mamba.cpp.o src/CMakeFiles/llama.dir/models/minicpm3.cpp.o src/CMakeFiles/llama.dir/models/minimax-m2.cpp.o src/CMakeFiles/llama.dir/models/mpt.cpp.o src/CMakeFiles/llama.dir/models/nemotron-h.cpp.o src/CMakeFiles/llama.dir/models/nemotron.cpp.o src/CMakeFiles/llama.dir/models/neo-bert.cpp.o src/CMakeFiles/llama.dir/models/olmo.cpp.o src/CMakeFiles/llama.dir/models/olmo2.cpp.o src/CMakeFiles/llama.dir/models/olmoe.cpp.o src/CMakeFiles/llama.dir/models/openai-moe-iswa.cpp.o src/CMakeFiles/llama.dir/models/openelm.cpp.o src/CMakeFiles/llama.dir/models/orion.cpp.o src/CMakeFiles/llama.dir/models/pangu-embedded.cpp.o src/CMakeFiles/llama.dir/models/phi2.cpp.o src/CMakeFiles/llama.dir/models/phi3.cpp.o src/CMakeFiles/llama.dir/models/plamo.cpp.o src/CMakeFiles/llama.dir/models/plamo2.cpp.o src/CMakeFiles/llama.dir/models/plm.cpp.o src/CMakeFiles/llama.dir/models/qwen.cpp.o src/CMakeFiles/llama.dir/models/qwen2.cpp.o src/CMakeFiles/llama.dir/models/qwen2moe.cpp.o src/CMakeFiles/llama.dir/models/qwen2vl.cpp.o src/CMakeFiles/llama.dir/models/qwen3.cpp.o src/CMakeFiles/llama.dir/models/qwen3vl.cpp.o src/CMakeFiles/llama.dir/models/qwen3vl-moe.cpp.o src/CMakeFiles/llama.dir/models/qwen3moe.cpp.o src/CMakeFiles/llama.dir/models/refact.cpp.o src/CMakeFiles/llama.dir/models/rwkv6-base.cpp.o src/CMakeFiles/llama.dir/models/rwkv6.cpp.o src/CMakeFiles/llama.dir/models/rwkv6qwen2.cpp.o src/CMakeFiles/llama.dir/models/rwkv7-base.cpp.o src/CMakeFiles/llama.dir/models/rwkv7.cpp.o src/CMakeFiles/llama.dir/models/seed-oss.cpp.o src/CMakeFiles/llama.dir/models/smallthinker.cpp.o src/CMakeFiles/llama.dir/models/smollm3.cpp.o src/CMakeFiles/llama.dir/models/stablelm.cpp.o src/CMakeFiles/llama.dir/models/starcoder.cpp.o src/CMakeFiles/llama.dir/models/starcoder2.cpp.o src/CMakeFiles/llama.dir/models/t5-dec.cpp.o src/CMakeFiles/llama.dir/models/t5-enc.cpp.o src/CMakeFiles/llama.dir/models/wavtokenizer-dec.cpp.o src/CMakeFiles/llama.dir/models/xverse.cpp.o src/CMakeFiles/llama.dir/models/graph-context-mamba.cpp.o  -Wl,-rpath,/nix/var/nix/builds/nix-80547-3760203744/source/build/bin  bin/libggml.0.9.4.dylib  bin/libggml-cpu.0.9.4.dylib  bin/libggml-metal.0.9.4.dylib  bin/libggml-vulkan.0.9.4.dylib  bin/libggml-base.0.9.4.dylib &amp;&amp; :
ld: malformed 64-bit a.b.c.d.e version number: 0.0.7062
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
[416/480] Building CXX object tools/mtmd/CMakeFiles/mtmd.dir/mtmd.cpp.o
ninja: build stopped: subcommand failed.</pre>
