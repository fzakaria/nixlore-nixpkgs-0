From: "emenel" <emenel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plezy: build but fails to run with sqlite error
Date: Thu, 03 Dec 2026 16:44:53 +0000
Message-ID: <597109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597109
X-GitHub-Login: emenel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

When running the `plezy` package the app launches but fails with error:

```
[I]  Startup phase: phase=dart_main elapsedMs=0
[I]  Startup phase: phase=runApp elapsedMs=0
[I]  Startup phase: phase=first_frame elapsedMs=11
[I]  Startup phase: phase=database_open_started elapsedMs=71
[E]  Startup initialization failed: [database] DriftRemoteException: Invalid argument(s): Couldn't resolve native function 'sqlite3_initialize' in 'package:sqlite3/src/ffi/libsqlite3.g.dart' : Failed to load dynamic library 'libsqlite3.so': Failed to load dynamic library 'libsqlite3.so': libsqlite3.so: cannot open shared object file: No such file or directory.
```


### Steps to reproduce

run `nix run nixpkgs#plezy`

### Minimal reproducer

```nix

```

### Expected behaviour

app runs without error

### Screenshots

_No response_

### Relevant log output

```console
[I]  Startup phase: phase=dart_main elapsedMs=0
[I]  Startup phase: phase=runApp elapsedMs=0
[I]  Startup phase: phase=first_frame elapsedMs=11
[I]  Startup phase: phase=database_open_started elapsedMs=71
[E]  Startup initialization failed: [database] DriftRemoteException: Invalid argument(s): Couldn't resolve native function 'sqlite3_initialize' in 'package:sqlite3/src/ffi/libsqlite3.g.dart' : Failed to load dynamic library 'libsqlite3.so': Failed to load dynamic library 'libsqlite3.so': libsqlite3.so: cannot open shared object file: No such file or directory.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.5, Guix System, noversion, nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.8`
 - nixpkgs: `not found`


### Notify maintainers

@mio-aotearoa @MiniHarinn @BatteredBunny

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
GitHub: https://github.com/NixOS/nixpkgs/issues/597109
