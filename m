From: "galderz" <galderz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: davmail-6.5.1: Fails to star on macos shell with a windows error
Date: Tue, 31 Mar 2026 15:55:50 +0000
Message-ID: <505388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505388
X-GitHub-Login: galderz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

```
$ davmail 
Using system provided JRE
openjdk version "21.0.8" 2025-07-15 LTS
OpenJDK Runtime Environment Zulu21.44+17-CA (build 21.0.8+9-LTS)
OpenJDK 64-Bit Server VM Zulu21.44+17-CA (build 21.0.8+9-LTS, mixed mode, sharing)
Libraries for platform win32 cannot be loaded because of incompatible environment
```

### Steps to reproduce

Install davmail in unstable and run it

### Expected behaviour

Not fail to start

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
$ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.07 MiB unpacked):
  /nix/store/ksbbp7hparv3l9jy4pwgb8vy0gziqwfb-DarwinTools-1
  /nix/store/f6maq2cyq1jvda0fqn9gxh3lrdcz6w65-nix-info
copying path '/nix/store/ksbbp7hparv3l9jy4pwgb8vy0gziqwfb-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/f6maq2cyq1jvda0fqn9gxh3lrdcz6w65-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.14.0) 2.32.4`
 - nixpkgs: `/nix/store/hswly4rm0a0z3fdkx5jcnsxfikdba9l1-source`
 - ```

### Notify maintainers


@peterhoeg
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505388
