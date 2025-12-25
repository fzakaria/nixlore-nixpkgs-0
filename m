From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: imhex: fails to launch
Date: Thu, 25 Dec 2025 02:07:53 +0000
Message-ID: <473982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473982
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

```
❯ nix run nixpkgs#imhex                                    
[13:06:10] [FATAL] [main | Main]               ImHex crashed during initial setup!
Error: N3xdg22BaseDirectoryExceptionE()::what() -> $XDG_RUNTIME_DIR must have 0700 as permissions
[13:06:10] [FATAL] [main | Main]               Printing stacktrace using implementation 'execinfo'
[13:06:10] [FATAL] [main | Main]                 (imhex) | ??
[13:06:10] [FATAL] [main | Main]                 (imhex) | ??
[13:06:10] [FATAL] [main | Main]                 (imhex) | ??
[13:06:10] [FATAL] [main | Main]                 (libstdc++.so.6) | ??
[13:06:10] [FATAL] [main | Main]                 (libstdc++.so.6) | std::unexpected()
[13:06:10] [FATAL] [main | Main]                 (libstdc++.so.6) | ??
[13:06:10] [FATAL] [main | Main]                 (libimhex.so.1.37.4) | xdg::BaseDirectories::BaseDirectories()
[13:06:10] [FATAL] [main | Main]                 (libimhex.so.1.37.4) | hex::paths::getDataPaths[abi:cxx11](bool)
[13:06:10] [FATAL] [main | Main]                 (libimhex.so.1.37.4) | hex::paths::impl::PluginPath::all[abi:cxx11]() const
[13:06:10] [FATAL] [main | Main]                 (libimhex.so.1.37.4) | hex::paths::impl::DefaultPath::read[abi:cxx11]() const
[13:06:10] [FATAL] [main | Main]                 (imhex) | ??
[13:06:10] [FATAL] [main | Main]                 (imhex) | ??
[13:06:10] [FATAL] [main | Main]                 (libc.so.6) | ??
[13:06:10] [FATAL] [main | Main]                 (libc.so.6) | __libc_start_main
[13:06:10] [FATAL] [main | Main]                 (imhex) | ??
[13:06:10] [FATAL] [main | Main]               Program terminated with uncaught exception: N3xdg22BaseDirectoryExceptionE()::what() -> $XDG_RUNTIME_DIR must have 0700 as permissions
[13:06:10] [INFO]  [main | Main]               Exit task 'Prepare exit' finished successfully
[13:06:10] [INFO]  [main | Main]               Exit task 'Unloading plugins' finished successfully
terminate called after throwing an instance of '__gnu_cxx::recursive_init_error'
  what():  std::exception
zsh: abort      nix run nixpkgs#imhex

```

### Steps to reproduce

^

### Expected behaviour

^

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata


 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2-cachyos, NixOS, 26.05 (Yarara), 26.05.20251221.a653104`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/1ny7brxnqbx6xilj7mjdlinzpb5a1s3i-source`



### Notify maintainers

@kashw2 @cafkafk @GovanifY @ryand56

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
GitHub: https://github.com/NixOS/nixpkgs/issues/473982
