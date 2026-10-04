From: "silikeite" <silikeite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: reaper-sws-extension : build failure on current unstable
Date: Sun, 04 Oct 2026 09:48:05 +0000
Message-ID: <570106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570106
X-GitHub-Login: silikeite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Building this package spits out an error (see attached log).

### Steps to reproduce

Build reaper-sws-extension on unstable rev c59305bab2065cfecc4944690d9eedbb56f3a9fa (timestamp:1790822859)

### Expected behaviour

Build succeeds.

### Screenshots

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/m00qavrn85gh2y7902yiq5s0z8ap06lj-reaper-sws-extension-2.14.0.7.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/ml40iaba40jxzf6j2xvgkkjnd6shi6sg-reaper-sws-extension-2.14.0.7
       Last 25 log lines:
       >   161 | };
       >       | ^
       >       | |
       >       | <brace-enclosed initializer list>
       > /build/source/Breeder/BR_ContextualToolbars.cpp:161:1: error: could not convert '{49, ContextAction::MIDI, 42782, 42750}' from '<brace-enclosed initializer list>' to 'const ContextAction'
       >   161 | };
       >       | ^
       >       | |
       >       | <brace-enclosed initializer list>
       > /build/source/Breeder/BR_ContextualToolbars.cpp:161:1: error: could not convert '{50, ContextAction::MIDI, 42783, 42751}' from '<brace-enclosed initializer list>' to 'const ContextAction'
       >   161 | };
       >       | ^
       >       | |
       >       | <brace-enclosed initializer list>
       > /build/source/Breeder/BR_ContextualToolbars.cpp:161:1: error: could not convert '{51, ContextAction::MIDI, 42784, 42752}' from '<brace-enclosed initializer list>' to 'const ContextAction'
       >   161 | };
       >       | ^
       >       | |
       >       | <brace-enclosed initializer list>
       > [ 56%] Building CXX object CMakeFiles/sws.dir/Breeder/BR_ReaScript.cpp.o
       > [ 57%] Building CXX object CMakeFiles/sws.dir/Breeder/BR_Tempo.cpp.o
       > make[2]: *** [CMakeFiles/sws.dir/build.make:303: CMakeFiles/sws.dir/Breeder/BR_ContextualToolbars.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:716: CMakeFiles/sws.dir/all] Error 2
       > make: *** [Makefile:156: all] Error 2
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.54, NixOS, 26.11 (Zokor), 26.11.20261001.c59305b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/fd5qgysvbfx27wj651swlr899w6jnbwd-source`

### Notify maintainers

@pancaek

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/570106
