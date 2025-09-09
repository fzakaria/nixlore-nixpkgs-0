From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/llama-cpp: Failed to create //.cache for shader cache (Read-only file system)---disabling.
Date: Tue, 09 Sep 2025 17:50:05 +0000
Message-ID: <441531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441531
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I'm trying to use the llama-cpp module, using pkgs.llama-cpp-vulkan as package. Doesn't work, fails with "Failed to create //.cache for shader cache (Read-only file system)---disabling." and then it just exits.

### Steps to reproduce

1. Set up the module
2. Rebuild system
3. Service fails to start

### Expected behaviour

The module and package just work.

### Screenshots

_No response_

### Relevant log output

```console
set 09 12:46:58 host systemd[1]: Started LLaMA C++ server.
set 09 12:46:58 host llama-server[159784]: Failed to create //.cache for shader cache (Read-only file system)---disabling.
set 09 12:46:58 host llama-server[159784]: ggml_vulkan: Found 1 Vulkan devices:
set 09 12:46:58 host llama-server[159784]: ggml_vulkan: 0 = Intel(R) Iris(R) Xe Graphics (ADL GT2) (Intel open-source Mesa driver) | uma: 1 | fp16: 1 | bf16: 0 | warp size: 32 | shared memory: 65536 | int dot: 1 | matrix cores: none
set 09 12:46:58 host systemd[1]: llama-cpp.service: Main process exited, code=exited, status=1/FAILURE
set 09 12:46:58 host systemd[1]: llama-cpp.service: Failed with result 'exit-code'.
set 09 12:46:58 host systemd[1]: llama-cpp.service: Consumed 81ms CPU time, 17M memory peak, 2.9M read from disk.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.3-zen1, NixOS, 25.11 (Xantusia), 25.11.20250905.8eb28ad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/6wpzhvnb026lab4b2pzph2qlql4zwasa-source`


### Notify maintainers

@newAM 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/441531
