From: "ClassicTim" <ClassicTim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: llvm_22
Date: Thu, 05 Feb 2026 10:32:55 +0000
Message-ID: <487193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487193
X-GitHub-Login: ClassicTim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

In my case I invoke build of llvm_22 in the following way - 

tmuxPlugins.fingers -> shards -> crystal -> llvm_22 and build of llvm_22 fails on darwin.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/320729297

### Relevant log output

```console
UNSUPPORTED: mlgo-utils :: corpus/combine_training_corpus_script.test (62112 of 62121)
UNSUPPORTED: mlgo-utils :: corpus/combine_training_corpus_test.py (62113 of 62121)
UNSUPPORTED: mlgo-utils :: corpus/extract_ir_script.test (62114 of 62121)
UNSUPPORTED: mlgo-utils :: corpus/extract_ir_test.py (62115 of 62121)
UNSUPPORTED: mlgo-utils :: corpus/make_corpus_script.test (62116 of 62121)
UNSUPPORTED: mlgo-utils :: corpus/make_corpus_test.py (62117 of 62121)
UNSUPPORTED: mlgo-utils :: pytype.test (62118 of 62121)
PASS: lit :: shtest-define.py (62119 of 62121)
PASS: lit :: xfail-cl.py (62120 of 62121)
PASS: lit :: verbosity.py (62121 of 62121)
********************
Failed Tests (1):
  LLVM-Unit :: Support/./SupportTests/ProgramEnvTest/TestExecuteEmptyEnvironment


Testing Time: 1329.09s

Total Discovered Tests: 72516
  Skipped          :    35 (0.05%)
  Unsupported      :  2704 (3.73%)
  Passed           : 69575 (95.94%)
  Expectedly Failed:   201 (0.28%)
  Failed           :     1 (0.00%)
FAILED: [code=1] CMakeFiles/check-all /nix/var/nix/builds/nix-15173-3769289556/llvm-src-22.1.0-rc2/llvm/build/CMakeFiles/check-all 
cd /nix/var/nix/builds/nix-15173-3769289556/llvm-src-22.1.0-rc2/llvm/build && /nix/store/l1w6bj9x2lawslmlgabds073460vss9k-python3-3.13.11-env/bin/python3.13 /nix/var/nix/builds/nix-15173-3769289556/llvm-src-22.1.0-rc2/llvm/build/./bin/llvm-lit --verbose -j4 --param polly_site_config=/nix/var/nix/builds/nix-15173-3769289556/llvm-src-22.1.0-rc2/llvm/build/tools/polly/test/lit.site.cfg --param polly_unit_site_config=/nix/var/nix/builds/nix-15173-3769289556/llvm-src-22.1.0-rc2/llvm/build/tools/polly/test/Unit/lit.site.cfg /nix/var/nix/builds/nix-15173-3769289556/llvm-src-22.1.0-rc2/llvm/build/utils/mlgo-utils /nix/var/nix/builds/nix-15173-3769289556/llvm-src-22.1.0-rc2/llvm/build/tools/polly/test /nix/var/nix/builds/nix-15173-3769289556/llvm-src-22.1.0-rc2/llvm/build/utils/lit /nix/var/nix/builds/nix-15173-3769289556/llvm-src-22.1.0-rc2/llvm/build/test
ninja: build stopped: subcommand failed.
```

### Additional context

_No response_

### System metadata

- system: "aarch64-darwin"
 - host os: Darwin 25.2.0, macOS 26.2
 - multi-user?: yes
 - sandbox: no
 - version: nix-env (Nix) 2.25.3
 - channels(root): "nixpkgs"
 - nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixpkgs

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/487193
