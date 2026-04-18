From: "blackxored" <blackxored@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: moonlight-qt: doesn't launch (code signature)
Date: Sat, 18 Apr 2026 23:28:00 +0000
Message-ID: <511261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511261
X-GitHub-Login: blackxored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Moonlight doesn't launch on macOS if you invoke Moonlight.app under Home Manager Apps. Is making something crash on apple side, which kills it due to no signature.

### Steps to reproduce

1. Basic config
```
home.packages = [pkgs.moonlight-qt];
```

2. Assume you have a workaround to copy apps to the application folder, or homeManager's `targets.darwin.copyApps.enable`.
3. Launch "~/Applications/Home Manager Apps/Moonlight.app"
4. Crash

### Expected behaviour

To launch and open.

### Screenshots

_No response_

### Relevant log output

```console
-------------------------------------
Translated Report (Full Report Below)
-------------------------------------
Process:             .Moonlight-wrapped [56782]
Path:                /Volumes/VOLUME/*/Moonlight.app/Contents/MacOS/.Moonlight-wrapped
Identifier:          .Moonlight-wrapped
Version:             ???
Code Type:           ARM-64 (Native)
Role:                Foreground
Parent Process:      launchd [1]
Coalition:           com.moonlight-stream.Moonlight [10802]
User ID:             501

Date/Time:           2026-04-18 16:26:32.8386 -0700
Launch Time:         2026-04-18 16:26:32.4204 -0700
Hardware Model:      Mac16,7
OS Version:          macOS 26.5 (25F5053d)
Release Type:        User

Crash Reporter Key:  7061D67D-1A62-BC49-B9DC-FF929015E9C2
Incident Identifier: 12B90A23-F093-4151-9B7B-8A4C89D440C8

Time Awake Since Boot: 59000 seconds

System Integrity Protection: enabled

Triggered by Thread: 0, Dispatch Queue: com.apple.main-thread

Exception Type:    EXC_BAD_ACCESS (SIGKILL (Code Signature Invalid))
Exception Subtype: UNKNOWN_0x32 at 0x0000000104317260
Exception Codes:   0x0000000000000032, 0x0000000104317260

Termination Reason:  Namespace CODESIGNING, Code 2, Invalid Page
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: aarch64-darwin
Additional system types: 
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511261
