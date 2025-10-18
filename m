From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] crystal_1_18: init at 1.18.2
Date: Sat, 18 Oct 2025 14:03:45 +0000
Message-ID: <453209.r3353601078@nixpkgs.nixlore.dev>
In-Reply-To: <453209@nixpkgs.nixlore.dev>
References: <453209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453209#pullrequestreview-3353601078
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please also include `crystal_1_18` in the list defined at https://github.com/NixOS/nixpkgs/blob/cd39f1bc00b74535bbbbad2f69a90ee8e7350999/pkgs/top-level/all-packages.nix#L4524-L4530.
The context is https://github.com/NixOS/nixpkgs/pull/437046.

---

The [nixpkgs-review](https://github.com/Mic92/nixpkgs-review) run appears to have failed for several packages.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 453209`
Commit: `b5012be0584634f0823c764a95a1e5150b1e895e`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- ameba
- blahaj
- invidious

  :white_check_mark: 20 packages built:

- ahk_x11
- ameba-ls
- amqpcat
- collision
- coverage-reporter
- crystal
- crystal.bin
- crystal.lib
- crystal2nix
- crystalline
- gi-crystal
- icr
- kakoune-cr
- lucky-cli
- mint
- oq
- rtfm
- shards
- thicket
- tmuxPlugins.fingers

---

Error logs: `x86_64-linux`

ameba
<pre>       Expected:   &quot;\n&quot; +
       &quot;\n&quot; +
       &quot;\e[36m:1:5\e[39m\n&quot; +
       &quot;\e[34m[C] Ameba/DummyRule: DummyRuleError\e[39m\n&quot; +
       &quot;&gt; \e[97ma = 22\e[39m\n&quot; +
       &quot;      \e[33m^\e[39m\n&quot; +
       &quot;\n&quot; +
       &quot;Finished in 633 microseconds\n&quot; +
       &quot;\e[31m1 inspected, 1 failure\e[39m\n&quot;
       to include: &quot;      \e[33m^\e[0m&quot;

     # spec/ameba/formatter/dot_formatter_spec.cr:64

Finished in 1.39 seconds
1290 examples, 1 failures, 0 errors, 5 pending

Failed examples:

crystal spec spec/ameba/formatter/dot_formatter_spec.cr:53 # Ameba::Formatter::DotFormatter #finished when issues found writes affected code by default
make: *** [Makefile:52: spec] Error 1</pre>

blahaj
<pre>       &quot;               \e[38;2;0;0;0m.\e[39m\e[38;2;0;0;0m.\e[39m  \e[38;2;61;165;66m.\e[39m\e[38;2;61;165;66m.\e[39m\e[38;2;61;165;66m.\e[39m\e[38;2;61;165;66m.\e[39m\e[38;2;61;165;66m.\e[39m\e[38;2;61;165;66m.\e[39m\e[38;2;61;165;66m.\e[39m\e[38;2;61;165;66m.\e[39m\e[38;2;61;165;66m.\e[39m\e[38;2;61;165;66m.\e[39m\e[38;2;61;165;66m.\e[39m\e[38;2;61;165;66m.\e[39m\e[38;2;61;165;66m.\e[39m\e[38;2;61;165;66m,\e[39m\e[38;2;61;165;66m*\e[39m\e[38;2;61;165;66m%\e[39m\e[38;2;61;165;66m%\e[39m\e[38;2;61;165;66m%\e[39m\e[38;2;61;165;66m%\e[39m\e[38;2;61;165;66m#\e[39m\e[38;2;61;165;66m%\e[39m\e[38;2;61;165;66m(\e[39m\e[38;2;61;165;66m(\e[39m\e[38;2;61;165;66m(\e[39m\e[38;2;61;165;66m(\e[39m\e[38;2;61;165;66m/\e[39m                                   \n&quot; +
       &quot;                       \e[38;2;167;211;121m*\e[39m\e[38;2;167;211;121m*\e[39m\e[38;2;167;211;121m,\e[39m\e[38;2;167;211;121m,\e[39m\e[38;2;167;211;121m,\e[39m\e[38;2;167;211;121m*\e[39m\e[38;2;167;211;121m*\e[39m\e[38;2;167;211;121m*\e[39m\e[38;2;167;211;121m*\e[39m\e[38;2;167;211;121m/\e[39m\e[38;2;167;211;121m/\e[39m\e[38;2;167;211;121m*\e[39m\e[38;2;167;211;121m(\e[39m\e[38;2;167;211;121m#\e[39m\e[38;2;167;211;121m#\e[39m\e[38;2;167;211;121m(\e[39m\e[38;2;167;211;121m(\e[39m\e[38;2;167;211;121m#\e[39m\e[38;2;167;211;121m#\e[39m\e[38;2;167;211;121m#\e[39m\e[38;2;167;211;121m(\e[39m\e[38;2;167;211;121m#\e[39m\e[38;2;167;211;121m(\e[39m\e[38;2;167;211;121m(\e[39m\e[38;2;167;211;121m(\e[39m                                \n&quot; +
       &quot;                                        \e[38;2;255;255;255m&amp;\e[39m\e[38;2;255;255;255m#\e[39m\e[38;2;255;255;255m(\e[39m\e[38;2;255;255;255m#\e[39m\e[38;2;255;255;255m/\e[39m\e[38;2;255;255;255m#\e[39m\e[38;2;255;255;255m(\e[39m\e[38;2;255;255;255m(\e[39m\e[38;2;255;255;255m(\e[39m\e[38;2;255;255;255m(\e[39m\e[38;2;255;255;255m(\e[39m\e[38;2;255;255;255m(\e[39m\e[38;2;255;255;255m(\e[39m\e[38;2;255;255;255m(\e[39m\e[38;2;255;255;255m#\e[39m                         \n&quot;

     # spec/colorizer_spec.cr:69

Finished in 17.97 milliseconds
16 examples, 7 failures, 0 errors, 0 pending

Failed examples:

crystal spec spec/colorizer_spec.cr:4 # Blahaj::Colorizer outputs a trans flag
crystal spec spec/colorizer_spec.cr:72 # Blahaj::Colorizer outputs a gay shark with its background colorized
crystal spec spec/colorizer_spec.cr:14 # Blahaj::Colorizer outputs a trans flag with 3x multiplier
crystal spec spec/colorizer_spec.cr:36 # Blahaj::Colorizer reads from ARGF and outputs a lesbian cowsay
crystal spec spec/colorizer_spec.cr:48 # Blahaj::Colorizer outputs an ace shark with each character colorized individually
crystal spec spec/colorizer_spec.cr:25 # Blahaj::Colorizer outputs an agender shark
crystal spec spec/colorizer_spec.cr:60 # Blahaj::Colorizer outputs an aro shark with each word colorized individually
Randomized with seed: 28470
make: *** [Makefile:24: test] Error 1</pre>

invidious
<pre> 933 | def read_bytes(type : T.class, format : IO::ByteFormat = IO::ByteFormat::SystemEndian) : T forall T
                                                                                                ^
Error: method IO::Memory#read_bytes must return Protodec::VarLong but it is returning Int64
[1/13] Parse
[1/13] Parse
[2/13] Semantic (top level)
[2/13] Semantic (top level)
[3/13] Semantic (new)
[3/13] Semantic (new)
[4/13] Semantic (type declarations)
[4/13] Semantic (type declarations)
[5/13] Semantic (abstract def check)
[5/13] Semantic (abstract def check)
[6/13] Semantic (restrictions augmenter)
[6/13] Semantic (restrictions augmenter)
[7/13] Semantic (ivars initializers)
[7/13] Semantic (ivars initializers)
[8/13] Semantic (cvars initializers)
[8/13] Semantic (cvars initializers)
[9/13] Semantic (main)                   </pre>

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- ameba
- blahaj
- invidious

  :white_check_mark: 20 packages built:

- ahk_x11
- ameba-ls
- amqpcat
- collision
- coverage-reporter
- crystal
- crystal.bin
- crystal.lib
- crystal2nix
- crystalline
- gi-crystal
- icr
- kakoune-cr
- lucky-cli
- mint
- oq
- rtfm
- shards
- thicket
- tmuxPlugins.fingers

---

Error logs: `aarch64-linux`

ameba
<pre>       Expected:   &quot;\n&quot; +
       &quot;\n&quot; +
       &quot;\e[36m:1:5\e[39m\n&quot; +
       &quot;\e[34m[C] Ameba/DummyRule: DummyRuleError\e[39m\n&quot; +
       &quot;&gt; \e[97ma = 22\e[39m\n&quot; +
       &quot;      \e[33m^\e[39m\n&quot; +
       &quot;\n&quot; +
       &quot;Finished in 457 microseconds\n&quot; +
       &quot;\e[31m1 inspected, 1 failure\e[39m\n&quot;
       to include: &quot;      \e[33m^\e[0m&quot;

     # spec/ameba/formatter/dot_formatter_spec.cr:64

Finished in 773.53 milliseconds
1290 examples, 1 failures, 0 errors, 5 pending

Failed examples:

crystal spec spec/ameba/formatter/dot_formatter_spec.cr:53 # Ameba::Formatter::DotFormatter #finished when issues found writes affected code by default
make: *** [Makefile:52: spec] Error 1</pre>

blahaj
<pre>       &quot;\e[38;2;0;0;0m               ..  .............,*%%%%#%((((/                                   \e[39m\n&quot; +
       &quot;\e[38;2;185;185;185m                       **,,,****//*(##((###(#(((                                \e[39m\n&quot; +
       &quot;\e[38;2;255;255;255m                                        &amp;#(#/#((((((((#                         \e[39m\n&quot;

     # spec/colorizer_spec.cr:33

Finished in 9.85 milliseconds
16 examples, 7 failures, 0 errors, 0 pending

Failed examples:

crystal spec spec/colorizer_spec.cr:4 # Blahaj::Colorizer outputs a trans flag
crystal spec spec/colorizer_spec.cr:72 # Blahaj::Colorizer outputs a gay shark with its background colorized
crystal spec spec/colorizer_spec.cr:14 # Blahaj::Colorizer outputs a trans flag with 3x multiplier
crystal spec spec/colorizer_spec.cr:48 # Blahaj::Colorizer outputs an ace shark with each character colorized individually
crystal spec spec/colorizer_spec.cr:60 # Blahaj::Colorizer outputs an aro shark with each word colorized individually
crystal spec spec/colorizer_spec.cr:36 # Blahaj::Colorizer reads from ARGF and outputs a lesbian cowsay
crystal spec spec/colorizer_spec.cr:25 # Blahaj::Colorizer outputs an agender shark
Randomized with seed: 42870
make: *** [Makefile:24: test] Error 1</pre>

invidious
<pre> 933 | def read_bytes(type : T.class, format : IO::ByteFormat = IO::ByteFormat::SystemEndian) : T forall T
                                                                                                ^
Error: method IO::Memory#read_bytes must return Protodec::VarLong but it is returning Int64
[1/13] Parse
[1/13] Parse
[2/13] Semantic (top level)
[2/13] Semantic (top level)
[3/13] Semantic (new)
[3/13] Semantic (new)
[4/13] Semantic (type declarations)
[4/13] Semantic (type declarations)
[5/13] Semantic (abstract def check)
[5/13] Semantic (abstract def check)
[6/13] Semantic (restrictions augmenter)
[6/13] Semantic (restrictions augmenter)
[7/13] Semantic (ivars initializers)
[7/13] Semantic (ivars initializers)
[8/13] Semantic (cvars initializers)
[8/13] Semantic (cvars initializers)
[9/13] Semantic (main)                   </pre>
