From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wyoming-piper: Attempt to use DefaultLogger but none has been registered
Date: Wed, 24 Sep 2025 06:29:01 +0000
Message-ID: <445723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445723
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug
More info here: https://github.com/NixOS/nixpkgs/issues/444597#issuecomment-3322741447

This issue used to be the same as https://github.com/rhasspy/wyoming-piper/issues/20, but was fixed by switching to wyoming-piper 2.0.0.


### Relevant log output

```console
Sep 23 09:16:47 sweenu systemd[1]: Started Wyoming Piper server instance main.
Sep 23 09:16:47 sweenu wyoming-piper[4926]: Error in cpuinfo: failed to parse processor information from /proc/cpuinfo
Sep 23 09:16:47 sweenu wyoming-piper[4926]: terminate called after throwing an instance of 'onnxruntime::OnnxRuntimeException'
Sep 23 09:16:47 sweenu wyoming-piper[4926]:   what():  /build/source/include/onnxruntime/core/common/logging/logging.h:371 static const onnxruntime::logging::Logger& onnxruntime::logging::LoggingManager::DefaultLogger() Attempt to use DefaultLogger but none has been registered.
Sep 23 09:16:48 sweenu systemd[1]: wyoming-piper-myPiperServer.service: Main process exited, code=dumped, status=6/ABRT
Sep 23 09:16:48 sweenu systemd[1]: wyoming-piper-myPiperServer.service: Failed with result 'core-dump'.
Sep 23 09:16:48 sweenu systemd[1]: wyoming-piper-myPiperServer.service: Consumed 499ms CPU time, 26.7M memory peak, 1.3M read from disk.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.4, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/081zspnjiwbq85jqhx89gkk2nbyrfg3y-source`

### Notify maintainers

@mweinelt 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/445723
