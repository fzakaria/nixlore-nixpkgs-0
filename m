From: "silikeite" <silikeite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: reaper-reapack-extension : build failure on current unstable
Date: Sun, 04 Oct 2026 09:50:54 +0000
Message-ID: <570107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570107
X-GitHub-Login: silikeite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Building this package spits out an error (see attached log).

### Steps to reproduce

Build reaper-reapack-extension on unstable rev https://github.com/NixOS/nixpkgs/commit/c59305bab2065cfecc4944690d9eedbb56f3a9fa (timestamp:1790822859)

### Expected behaviour

Build succeeds.

### Screenshots

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/s6inm4w61g19926mrx8spcpb7g2jxx9i-reaper-reapack-extension-1.2.5.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/g4nn5hjlfc5lvpdpnkfxlfvdimz46nyd-reaper-reapack-extension-1.2.5
       Last 25 log lines:
       >       |                             ^
       > /build/source/src/browser_entry.cpp:250:29: note: add explicit 'this' or '*this' capture
       > [ 42%] Building CXX object src/CMakeFiles/reapack.dir/filesystem.cpp.o
       > /build/source/src/about.cpp: In lambda function:
       > /build/source/src/about.cpp:63:32: error: implicit capture of 'this' via '[=]' is deprecated in C++20 [-Werror=deprecated]
       >    63 |   m_list->onFillContextMenu >> [=] (Menu &m, int i) { return m_delegate->fillContextMenu(m, i); };
       >       |                                ^
       > /build/source/src/about.cpp:63:32: note: add explicit 'this' or '*this' capture
       > /build/source/src/about.cpp: In lambda function:
       > /build/source/src/about.cpp:64:25: error: implicit capture of 'this' via '[=]' is deprecated in C++20 [-Werror=deprecated]
       >    64 |   m_list->onActivate >> [=] { m_delegate->itemActivated(); };
       >       |                         ^
       > /build/source/src/about.cpp:64:25: note: add explicit 'this' or '*this' capture
       > [ 44%] Building CXX object src/CMakeFiles/reapack.dir/filter.cpp.o
       > cc1plus: all warnings being treated as errors
       > make[2]: *** [src/CMakeFiles/reapack.dir/build.make:186: src/CMakeFiles/reapack.dir/archive_tasks.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > cc1plus: all warnings being treated as errors
       > make[2]: *** [src/CMakeFiles/reapack.dir/build.make:214: src/CMakeFiles/reapack.dir/browser_entry.cpp.o] Error 1
       > cc1plus: all warnings being treated as errors
       > make[2]: *** [src/CMakeFiles/reapack.dir/build.make:200: src/CMakeFiles/reapack.dir/browser.cpp.o] Error 1
       > cc1plus: all warnings being treated as errors
       > make[2]: *** [src/CMakeFiles/reapack.dir/build.make:88: src/CMakeFiles/reapack.dir/about.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:340: src/CMakeFiles/reapack.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
```

### Additional context

_No response_

### System metadata

- system: "x86_64-linux"
- host os: Linux 6.18.54, NixOS, 26.11 (Zokor), 26.11.20261001.c59305b
- multi-user?: yes
- sandbox: yes
- version: nix-env (Nix) 2.34.8
- nixpkgs: /nix/store/fd5qgysvbfx27wj651swlr899w6jnbwd-source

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
GitHub: https://github.com/NixOS/nixpkgs/issues/570107
