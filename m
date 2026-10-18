From: "Fijxu" <Fijxu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: set crystal_1_21 as default
Date: Sun, 18 Oct 2026 01:04:42 +0000
Message-ID: <575429.c6244028732@nixpkgs.nixlore.dev>
In-Reply-To: <575429@nixpkgs.nixlore.dev>
References: <575429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575429#issuecomment-6244028732
X-GitHub-Login: Fijxu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575429`
Commit: `82f1c6c3e196c64d04ebc7c611580486ae318d2f`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- amqpcat
- crystalline
- icr
- kakoune-cr
- mint

  :white_check_mark: 15 packages built:

- ahk_x11
- ameba
- ameba-ls
- blahaj
- collision
- coverage-reporter
- crystal2nix
- gi-crystal
- invidious
- lucky-cli
- oq
- rtfm
- shards
- thicket
- tmuxPlugins.fingers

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
