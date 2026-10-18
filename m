From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] crystal: 1.20.x -> 1.21.x; crystalline: 0.18.0 -> 0.20.0
Date: Sun, 18 Oct 2026 02:38:19 +0000
Message-ID: <575465.c6244805477@nixpkgs.nixlore.dev>
In-Reply-To: <575465@nixpkgs.nixlore.dev>
References: <575465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575465#issuecomment-6244805477
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575465 --tests`
Commit: `8a6f498fd6ae75c4ce61238cf8c344778f296cf6`

---
### `x86_64-linux`

  ❌ 6 packages failed to build:

- amqpcat
- amqpcat.tests.version
- crystalline
- icr
- kakoune-cr
- mint

  ✅ 1 test built:

- invidious.tests.invidious

  ✅ 15 packages built:

- ahk_x11
- ameba
- ameba-ls
- blahaj
- crystal2nix
- coverage-reporter
- shards
- thicket
- gi-crystal
- invidious
- oq
- lucky-cli
- tmuxPlugins.fingers
- rtfm
- collision

---
### `aarch64-linux`

  ❌ 6 packages failed to build:

- crystalline
- amqpcat
- amqpcat.tests.version
- mint
- icr
- kakoune-cr

  ✅ 1 test built:

- invidious.tests.invidious

  ✅ 15 packages built:

- lucky-cli
- shards
- blahaj
- coverage-reporter
- ameba-ls
- ameba
- ahk_x11
- oq
- gi-crystal
- thicket
- tmuxPlugins.fingers
- crystal2nix
- invidious
- rtfm
- collision

---
### `aarch64-darwin`

  ❌ 6 packages failed to build:

- icr
- kakoune-cr
- amqpcat
- amqpcat.tests.version
- crystalline
- mint

  ✅ 11 packages built:

- shards
- coverage-reporter
- thicket
- oq
- blahaj
- ameba
- tmuxPlugins.fingers
- ameba-ls
- lucky-cli
- crystal2nix
- gi-crystal

---

Error logs: `x86_64-linux`

amqpcat
<pre>[9/14] Semantic (main)
Error target amqpcat failed to compile:
Showing last frame. Use --error-trace for full trace.

In lib/amq-protocol/src/amq/protocol/table.cr:230:14

 230 | if io.@writeable
          ^
Error: can&#x27;t infer the type of instance variable &#x27;@writeable&#x27; of IO::Memory

Did you mean &#x27;@writable&#x27;?

Could you add a type annotation like this

    class IO::Memory
      @writeable : Type
    end

replacing `Type` with the expected type of `@writeable`?
</pre>

crystalline
<pre>Showing last frame. Use --error-trace for full trace.

In /nix/store/ka6664xzrwa1cpf4d8rsdaz7mifj1wzs-crystal-1.21.0-lib/crystal/compiler/crystal/compiler.cr:18:34

 18 | def self.new(message, exit : Command::Exit)
                                   ^------------
Error: undefined constant Command::Exit
[1/14] Parse
[1/14] Parse
[2/14] Semantic (top level)
[2/14] Semantic (top level)
[3/14] Semantic (new)
[3/14] Semantic (new)
[4/14] Semantic (type declarations)
[4/14] Semantic (type declarations)
[5/14] Semantic (abstract def check)
[5/14] Semantic (abstract def check)
[6/14] Semantic (restrictions augmenter)
[6/14] Semantic (restrictions augmenter)
[7/14] Semantic (ivars initializers)     </pre>

icr
<pre>[4/14] Semantic (type declarations)
[5/14] Semantic (abstract def check)
[5/14] Semantic (abstract def check)
[6/14] Semantic (restrictions augmenter)
[6/14] Semantic (restrictions augmenter)
[7/14] Semantic (ivars initializers)
[7/14] Semantic (ivars initializers)
[8/14] Semantic (cvars initializers)
[8/14] Semantic (cvars initializers)
[9/14] Semantic (main)
Error target icr failed to compile:
Showing last frame. Use --error-trace for full trace.

In src/icr/highlighter.cr:176:13

 176 | lexer.next_string_array_token
             ^----------------------
Error: undefined method &#x27;next_string_array_token&#x27; for Crystal::Lexer

make: *** [Makefile:7: build] Error 1</pre>

kakoune-cr
<pre>[4/14] Semantic (type declarations)
[4/14] Semantic (type declarations)
[5/14] Semantic (abstract def check)
[5/14] Semantic (abstract def check)
[6/14] Semantic (restrictions augmenter)
[6/14] Semantic (restrictions augmenter)
[7/14] Semantic (ivars initializers)
[7/14] Semantic (ivars initializers)
[8/14] Semantic (cvars initializers)
[8/14] Semantic (cvars initializers)
[9/14] Semantic (main)
Error target kcr failed to compile:
Showing last frame. Use --error-trace for full trace.

In src/main.cr:5:14

 5 | Kakoune::CLI.start(ARGV)
                  ^----
Error: Process fork is unsupported with multithreaded mode
</pre>

mint
<pre>[4/14] Semantic (type declarations)
[4/14] Semantic (type declarations)
[5/14] Semantic (abstract def check)
[5/14] Semantic (abstract def check)
[6/14] Semantic (restrictions augmenter)
[6/14] Semantic (restrictions augmenter)
[7/14] Semantic (ivars initializers)
[7/14] Semantic (ivars initializers)
[8/14] Semantic (cvars initializers)
[8/14] Semantic (cvars initializers)
[9/14] Semantic (main)
Error target ameba failed to compile:
Showing last frame. Use --error-trace for full trace.

In lib/ameba/src/ameba/tokenizer.cr:86:15

 86 | lexer.next_string_array_token
            ^----------------------
Error: undefined method &#x27;next_string_array_token&#x27; for Crystal::Lexer (compile-time type is Crystal::Lexer+)
</pre>

---

Error logs: `aarch64-linux`

crystalline
<pre>source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
The &#x27;preview_mt&#x27; flag is deprecated. Resize the default execution context, or start additional contexts instead.

A total of 1 warnings were found.
Showing last frame. Use --error-trace for full trace.

In /nix/store/6hcihiwy6iayindk9m494gqcs90dqll6-crystal-1.21.0-lib/crystal/compiler/crystal/compiler.cr:18:34

 18 | def self.new(message, exit : Command::Exit)
                                   ^------------
Error: undefined constant Command::Exit
</pre>

amqpcat
<pre>crystal build -o /build/source/bin/amqpcat src/cli.cr --verbose --release --progress
Error target amqpcat failed to compile:
Showing last frame. Use --error-trace for full trace.

In lib/amq-protocol/src/amq/protocol/table.cr:230:14

 230 | if io.@writeable
          ^
Error: can&#x27;t infer the type of instance variable &#x27;@writeable&#x27; of IO::Memory

Did you mean &#x27;@writable&#x27;?

Could you add a type annotation like this

    class IO::Memory
      @writeable : Type
    end

replacing `Type` with the expected type of `@writeable`?
</pre>

mint
<pre>admiral: checking...
dotenv: checking...
markd: checking...
ansi-escapes: checking...
Dependencies are satisfied
mkdir /build/source/bin
Building: mint
crystal build -o /build/source/bin/mint src/mint.cr --verbose --release --progress
gcc _main.o3.o -o /build/source/bin/mint  -rdynamic -L/nix/store/s77745v1ssjpkbpm47890a1sh895d694-boehm-gc-8.2.12/lib -L/nix/store/3g2mlwyf1wkiwkjcv86hi9j9d73r9xz9-pcre2-10.49/lib -L/nix/store/l16aqknwk2ijppyzf1zbbnvamvnkk2c7-libevent-2.1.13/lib -L/nix/store/0120hrb5l13ynqmf66wz1cd6fnsb4s1y-libyaml-0.2.5/lib -L/nix/store/nw9zbfc171gdsali7fcgl6rayfy5ykkx-zlib-1.3.2/lib -L/nix/store/3biijnc5zjs4zscval0a0qn0gszd5fyh-libxml2-2.15.4/lib -L/nix/store/33r0n37000780rlkipq2zna6yn0aw20f-openssl-3.5.9/lib -L/nix/store/3biijnc5zjs4zscval0a0qn0gszd5fyh-libxml2-2.15.4/lib -lxml2 `command -v pkg-config &gt; /dev/null &amp;&amp; pkg-config --libs --silence-errors libssl || printf %s &#x27;-lssl -lcrypto&#x27;` `command -v pkg-config &gt; /dev/null &amp;&amp; pkg-config --libs --silence-errors libcrypto || printf %s &#x27;-lcrypto&#x27;` -lz -L/nix/store/3g2mlwyf1wkiwkjcv86hi9j9d73r9xz9-pcre2-10.49/lib -lpcre2-8 -lm -L/nix/store/s77745v1ssjpkbpm47890a1sh895d694-boehm-gc-8.2.12/lib -lgc -lpthread -ldl -lpthread -lpthread -ldl
Building: ameba
crystal build -o /build/source/bin/ameba lib/ameba/bin/ameba.cr --verbose --release --progress
Error target ameba failed to compile:
Showing last frame. Use --error-trace for full trace.

In lib/ameba/src/ameba/tokenizer.cr:86:15

 86 | lexer.next_string_array_token
            ^----------------------
Error: undefined method &#x27;next_string_array_token&#x27; for Crystal::Lexer (compile-time type is Crystal::Lexer+)
</pre>

icr
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
/nix/store/mwqig0cjg03rywd37pyfx3kgq7xd0f1j-shards-0.20.0/bin/shards build --release --progress --verbose
readline: checking...
Dependencies are satisfied
Building: icr
crystal build -o /build/source/bin/icr src/icr/cli.cr --verbose --release --progress
Error target icr failed to compile:
Showing last frame. Use --error-trace for full trace.

In src/icr/highlighter.cr:176:13

 176 | lexer.next_string_array_token
             ^----------------------
Error: undefined method &#x27;next_string_array_token&#x27; for Crystal::Lexer

make: *** [Makefile:7: build] Error 1</pre>

kakoune-cr
<pre>Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
substituteStream() in derivation kakoune.cr-0-unstable-2021-11-12: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;src/kakoune/version.cr&#x27;)
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
fifo: checking...
rsub: checking...
Dependencies are satisfied
mkdir /build/source/bin
Building: kcr
crystal build -o /build/source/bin/kcr src/main.cr --verbose --release --progress
Error target kcr failed to compile:
Showing last frame. Use --error-trace for full trace.

In src/main.cr:5:14

 5 | Kakoune::CLI.start(ARGV)
                  ^----
Error: Process fork is unsupported with multithreaded mode
</pre>

---

Error logs: `aarch64-darwin`

icr
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
/nix/store/k1whnscd82svpn57b66m7iqmpbbxyqij-shards-0.20.0/bin/shards build --release --progress --verbose
readline: checking...
Dependencies are satisfied
Building: icr
crystal build -o /nix/var/nix/builds/nix-28192-488245725/source/bin/icr src/icr/cli.cr --verbose --release --progress
Error target icr failed to compile:
Showing last frame. Use --error-trace for full trace.

In src/icr/highlighter.cr:176:13

 176 | lexer.next_string_array_token
             ^----------------------
Error: undefined method &#x27;next_string_array_token&#x27; for Crystal::Lexer

make: *** [Makefile:7: build] Error 1</pre>

kakoune-cr
<pre>Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
substituteStream() in derivation kakoune.cr-0-unstable-2021-11-12: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;src/kakoune/version.cr&#x27;)
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
fifo: checking...
rsub: checking...
Dependencies are satisfied
mkdir /nix/var/nix/builds/nix-28352-2386347502/source/bin
Building: kcr
crystal build -o /nix/var/nix/builds/nix-28352-2386347502/source/bin/kcr src/main.cr --verbose --release --progress
Error target kcr failed to compile:
Showing last frame. Use --error-trace for full trace.

In src/main.cr:5:14

 5 | Kakoune::CLI.start(ARGV)
                  ^----
Error: Process fork is unsupported with multithreaded mode
</pre>

amqpcat
<pre>crystal build -o /nix/var/nix/builds/nix-28034-534350115/source/bin/amqpcat src/cli.cr --verbose --release --progress
Error target amqpcat failed to compile:
Showing last frame. Use --error-trace for full trace.

In lib/amq-protocol/src/amq/protocol/table.cr:230:14

 230 | if io.@writeable
          ^
Error: can&#x27;t infer the type of instance variable &#x27;@writeable&#x27; of IO::Memory

Did you mean &#x27;@writable&#x27;?

Could you add a type annotation like this

    class IO::Memory
      @writeable : Type
    end

replacing `Type` with the expected type of `@writeable`?
</pre>

crystalline
<pre>unpacking source archive /nix/store/1z2hiy3sx7nizr8yi07xrgkfvxcg5yvc-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
The &#x27;preview_mt&#x27; flag is deprecated. Resize the default execution context, or start additional contexts instead.

A total of 1 warnings were found.
Showing last frame. Use --error-trace for full trace.

In /nix/store/dh2kpjs1wcbh8k1x0y8hqrwm111ng55n-crystal-1.21.0-lib/crystal/compiler/crystal/compiler.cr:18:34

 18 | def self.new(message, exit : Command::Exit)
                                   ^------------
Error: undefined constant Command::Exit</pre>

mint
<pre>admiral: checking...
dotenv: checking...
markd: checking...
ansi-escapes: checking...
Dependencies are satisfied
mkdir /nix/var/nix/builds/nix-28457-549451407/source/bin
Building: mint
crystal build -o /nix/var/nix/builds/nix-28457-549451407/source/bin/mint src/mint.cr --verbose --release --progress
clang _main.o3.o -o /nix/var/nix/builds/nix-28457-549451407/source/bin/mint  -rdynamic -L/nix/store/5mkmlw9szjnq7xigx4ci52b99x7fwzy2-boehm-gc-8.2.12/lib -L/nix/store/9xb95psp964k4fwf5sabazj3k9zbi8jq-pcre2-10.49/lib -L/nix/store/lshwmk3xyadyk1mbiv16fyfmzlvrh2ql-libevent-2.1.13/lib -L/nix/store/5sjz5kmb0xyzgbh8qfgkby4093br1by7-libyaml-0.2.5/lib -L/nix/store/arspcb0pa15f9f2b079k1kpqik297fxz-zlib-1.3.2/lib -L/nix/store/5pdi5bq35qs6av37wsaf6qkkbghwhhvz-libxml2-2.15.4/lib -L/nix/store/pnfqc3xvk68sfni9n3j511h1syb26rmy-openssl-3.5.9/lib -L/nix/store/jaixg82zxmqjbn2s6grpd31jq0yygzc1-libiconv-115.100.1/lib -L/nix/store/5pdi5bq35qs6av37wsaf6qkkbghwhhvz-libxml2-2.15.4/lib -lxml2 `command -v pkg-config &gt; /dev/null &amp;&amp; pkg-config --libs --silence-errors libssl || printf %s &#x27;-lssl -lcrypto&#x27;` `command -v pkg-config &gt; /dev/null &amp;&amp; pkg-config --libs --silence-errors libcrypto || printf %s &#x27;-lcrypto&#x27;` -lz -L/nix/store/9xb95psp964k4fwf5sabazj3k9zbi8jq-pcre2-10.49/lib -lpcre2-8 -L/nix/store/5mkmlw9szjnq7xigx4ci52b99x7fwzy2-boehm-gc-8.2.12/lib -lgc -lpthread -liconv
Building: ameba
crystal build -o /nix/var/nix/builds/nix-28457-549451407/source/bin/ameba lib/ameba/bin/ameba.cr --verbose --release --progress
Error target ameba failed to compile:
Showing last frame. Use --error-trace for full trace.

In lib/ameba/src/ameba/tokenizer.cr:86:15

 86 | lexer.next_string_array_token
            ^----------------------
Error: undefined method &#x27;next_string_array_token&#x27; for Crystal::Lexer (compile-time type is Crystal::Lexer+)
</pre>
