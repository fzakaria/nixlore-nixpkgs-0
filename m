From: "allspike" <allspike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dusklight-1.3.1
Date: Sun, 16 Aug 2026 16:52:38 +0000
Message-ID: <553376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553376
X-GitHub-Login: allspike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Failure when building

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/341722194

### Relevant log output

```console
error: Cannot build '/nix/store/vciqvx75rswprkyl20jswq7r6pa3jf5p-dusklight-1.3.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/nbscr07f7dmklijzxiwsl5qsay1k169v-dusklight-1.3.1
       Last 25 log lines:
       >                  from /build/source/extern/aurora/lib/dolphin/card.cpp:1:
       > /build/source/extern/aurora/include/dolphin/os.h:306:9: note: this is the location of the previous definition
       >   306 | #define ASSERT(cond) ASSERTLINE(__LINE__, cond)
       >       |         ^~~~~~
       > [361/1780] Building CXX object extern/aurora/CMakeFiles/aurora_pad.dir/lib/dolphin/pad/pad.cpp.o
       > /build/source/extern/aurora/lib/dolphin/pad/pad.cpp:468:27: warning: multi-character character constant [-Wmultichar]
       >   468 |   if (magic != SBIG('CTRL')) {
       >       |                           ^
       > /build/source/extern/aurora/lib/dolphin/pad/pad.cpp:468:27: warning: multi-character character constant [-Wmultichar]
       > /build/source/extern/aurora/lib/dolphin/pad/pad.cpp:468:27: warning: multi-character character constant [-Wmultichar]
       > /build/source/extern/aurora/lib/dolphin/pad/pad.cpp:468:27: warning: multi-character character constant [-Wmultichar]
       > /build/source/extern/aurora/lib/dolphin/pad/pad.cpp:1158:49: warning: multi-character character constant [-Wmultichar]
       >  1158 | constexpr uint32_t k_keyboardMagic = SBIG('KBND');
       >       |                                                 ^
       > /build/source/extern/aurora/lib/dolphin/pad/pad.cpp:1158:49: warning: multi-character character constant [-Wmultichar]
       > /build/source/extern/aurora/lib/dolphin/pad/pad.cpp:1158:49: warning: multi-character character constant [-Wmultichar]
       > /build/source/extern/aurora/lib/dolphin/pad/pad.cpp:1158:49: warning: multi-character character constant [-Wmultichar]
       > /build/source/extern/aurora/lib/dolphin/pad/pad.cpp:1277:43: warning: multi-character character constant [-Wmultichar]
       >  1277 |     constexpr uint32_t magic = SBIG('CTRL');
       >       |                                           ^
       > /build/source/extern/aurora/lib/dolphin/pad/pad.cpp:1277:43: warning: multi-character character constant [-Wmultichar]
       > /build/source/extern/aurora/lib/dolphin/pad/pad.cpp:1277:43: warning: multi-character character constant [-Wmultichar]
       > /build/source/extern/aurora/lib/dolphin/pad/pad.cpp:1277:43: warning: multi-character character constant [-Wmultichar]
       > [362/1780] Building C object extern/aurora/extern/CMakeFiles/sqlite3.dir/nix/store/w048fdidps36q1fx3ji7sjayq37bvnni-source/sqlite3.c.o
       > ninja: build stopped: subcommand failed.
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 7.1.5-zen1, NixOS, 26.11 (Zokor), 26.11.20260810.2fcb964`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/v3q54nkmkyvlrqihq7gjqpmsgan83049-source`

### Notify maintainers

@liberodark 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/553376
