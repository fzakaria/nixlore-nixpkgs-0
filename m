From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: 1.147.0 -> 1.160.0
Date: Sun, 27 Sep 2026 12:42:59 +0000
Message-ID: <546434.rc4115371592@nixpkgs.nixlore.dev>
In-Reply-To: <546434.patch.e050f0f8dab6@nixpkgs.nixlore.dev>
References: <546434@nixpkgs.nixlore.dev> <546434.patch.e050f0f8dab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546434#discussion_r4115371592
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/circt/sv-lang.nix b/pkgs/by-name/ci/circt/sv-lang.nix

You may have to override `patches` as well, i get this when merged on top of master:

```
sv-lang> building '/nix/store/f7ps5x4j5vhf5jaxd7qr13yfniqxg92f-sv-lang-11.0.drv'
sv-lang> structuredAttrs is enabled
sv-lang> Running phase: unpackPhase
sv-lang> unpacking source archive /nix/store/l1mxqxi7rm2qhmc84fvlw171akjc9x3q-source
sv-lang> source root is source
sv-lang> Running phase: patchPhase
sv-lang> applying patch /nix/store/nb2vygdsk4f46pq5cw7pxkwa9as34cfn-fmt-12.2.patch
sv-lang> patching file bindings/python/pyslang.h
sv-lang> Reversed (or previously applied) patch detected!  Assume -R? [n]
sv-lang> Apply anyway? [n]
sv-lang> Skipping patch.
sv-lang> 1 out of 1 hunk ignored -- saving rejects to file bindings/python/pyslang.h.rej
sv-lang> patching file include/slang/util/CommandLine.h
sv-lang> Reversed (or previously applied) patch detected!  Assume -R? [n]
sv-lang> Apply anyway? [n]
sv-lang> Skipping patch.
sv-lang> 1 out of 1 hunk ignored -- saving rejects to file include/slang/util/CommandLine.h.rej
sv-lang> patching file source/analysis/AbstractFlowAnalysis.cpp
sv-lang> Reversed (or previously applied) patch detected!  Assume -R? [n]
sv-lang> Apply anyway? [n]
sv-lang> Skipping patch.
sv-lang> 1 out of 1 hunk ignored -- saving rejects to file source/analysis/AbstractFlowAnalysis.cpp.rej
sv-lang> patching file source/ast/Compilation.cpp
sv-lang> Reversed (or previously applied) patch detected!  Assume -R? [n]
sv-lang> Apply anyway? [n]
sv-lang> Skipping patch.
sv-lang> 1 out of 1 hunk ignored -- saving rejects to file source/ast/Compilation.cpp.rej
sv-lang> patching file source/ast/statements/ConditionalStatements.cpp
sv-lang> Reversed (or previously applied) patch detected!  Assume -R? [n]
sv-lang> Apply anyway? [n]
sv-lang> Skipping patch.
sv-lang> 1 out of 1 hunk ignored -- saving rejects to file source/ast/statements/ConditionalStatements.cpp.rej
sv-lang> patching file source/ast/symbols/MemberSymbols.cpp
sv-lang> Reversed (or previously applied) patch detected!  Assume -R? [n]
sv-lang> Apply anyway? [n]
sv-lang> Skipping patch.
sv-lang> 1 out of 1 hunk ignored -- saving rejects to file source/ast/symbols/MemberSymbols.cpp.rej
sv-lang> patching file source/driver/SourceLoader.cpp
sv-lang> Reversed (or previously applied) patch detected!  Assume -R? [n]
sv-lang> Apply anyway? [n]
sv-lang> Skipping patch.
sv-lang> 1 out of 1 hunk ignored -- saving rejects to file source/driver/SourceLoader.cpp.rej
sv-lang> patching file source/numeric/SVInt.cpp
sv-lang> Reversed (or previously applied) patch detected!  Assume -R? [n]
sv-lang> Apply anyway? [n]
sv-lang> Skipping patch.
sv-lang> 1 out of 1 hunk ignored -- saving rejects to file source/numeric/SVInt.cpp.rej
sv-lang> patching file source/numeric/Time.cpp
sv-lang> Reversed (or previously applied) patch detected!  Assume -R? [n]
sv-lang> Apply anyway? [n]
sv-lang> Skipping patch.
sv-lang> 1 out of 1 hunk ignored -- saving rejects to file source/numeric/Time.cpp.rej
sv-lang> patching file source/parsing/Lexer.cpp
sv-lang> Reversed (or previously applied) patch detected!  Assume -R? [n]
sv-lang> Apply anyway? [n]
sv-lang> Skipping patch.
sv-lang> 1 out of 1 hunk ignored -- saving rejects to file source/parsing/Lexer.cpp.rej
sv-lang> patching file source/util/CommandLine.cpp
sv-lang> Reversed (or previously applied) patch detected!  Assume -R? [n]
sv-lang> Apply anyway? [n]
sv-lang> Skipping patch.
sv-lang> 1 out of 1 hunk ignored -- saving rejects to file source/util/CommandLine.cpp.rej
sv-lang> patching file source/util/TimeTrace.cpp
sv-lang> Reversed (or previously applied) patch detected!  Assume -R? [n]
sv-lang> Apply anyway? [n]
sv-lang> Skipping patch.
sv-lang> 1 out of 1 hunk ignored -- saving rejects to file source/util/TimeTrace.cpp.rej
sv-lang> patching file source/util/Util.cpp
sv-lang> Reversed (or previously applied) patch detected!  Assume -R? [n]
sv-lang> Apply anyway? [n]
sv-lang> Skipping patch.
sv-lang> 1 out of 1 hunk ignored -- saving rejects to file source/util/Util.cpp.rej
sv-lang> patching file tests/unittests/DriverTests.cpp
sv-lang> Reversed (or previously applied) patch detected!  Assume -R? [n]
sv-lang> Apply anyway? [n]
sv-lang> Skipping patch.
sv-lang> 1 out of 1 hunk ignored -- saving rejects to file tests/unittests/DriverTests.cpp.rej
sv-lang> patching file tests/unittests/analysis/CaseAnalysisTests.cpp
sv-lang> Reversed (or previously applied) patch detected!  Assume -R? [n]
sv-lang> Apply anyway? [n]
sv-lang> Skipping patch.
sv-lang> 1 out of 1 hunk ignored -- saving rejects to file tests/unittests/analysis/CaseAnalysisTests.cpp.rej
sv-lang> patching file tests/unittests/parsing/VisitorTests.cpp
sv-lang> Reversed (or previously applied) patch detected!  Assume -R? [n]
sv-lang> Apply anyway? [n]
sv-lang> Skipping patch.
sv-lang> 1 out of 1 hunk ignored -- saving rejects to file tests/unittests/parsing/VisitorTests.cpp.rej
```
