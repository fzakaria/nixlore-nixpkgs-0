From: "rx-link" <rx-link@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mingw-w64-13.0.0
Date: Tue, 24 Feb 2026 13:29:25 +0000
Message-ID: <493660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493660
X-GitHub-Login: rx-link
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

Build the package against stable or unstable.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/v7gh7yhipvi4lsi56h5b90sc91sffk3l-mingw-w64-13.0.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/21i8fwrxfwv69gls8ap5fz46dg3vkc72-mingw-w64-13.0.0-dev
         /nix/store/597p2hxj7r2lvam30zia390j928mbydr-mingw-w64-13.0.0
       Last 25 log lines:
       > checking host system type... x86_64-pc-linux-gnu
       > checking for sysroot... /nix/store/597p2hxj7r2lvam30zia390j928mbydr-mingw-w64-13.0.0
       > checking for a sed that does not truncate output... /nix/store/ryz8kcrm2bxpccllfqlb7qldsfnqp5c2-gnused-4.9/bin/sed
       > checking for gawk... (cached) gawk
       > checking for gcc... gcc
       > checking whether we are cross compiling... yes
       > checking for suffix of object files... o
       > checking whether the compiler supports GNU C... yes
       > checking whether gcc accepts -g... yes
       > checking for gcc option to enable C11 features... unsupported
       > checking for gcc option to enable C99 features... unsupported
       > checking for gcc option to enable C89 features... unsupported
       > checking whether gcc understands -c and -o together... yes
       > checking whether make supports the include directive... yes (GNU style)
       > checking dependency style of gcc... gcc3
       > checking whether the compiler supports GNU C++... yes
       > checking whether g++ accepts -g... yes
       > checking for g++ option to enable C++11 features... unsupported
       > checking for g++ option to enable C++98 features... unsupported
       > checking dependency style of g++... gcc3
       > checking how to run the C preprocessor... /lib/cpp
       > configure: error: in '/build/mingw-w64-v13.0.0/mingw-w64-crt':
       > configure: error: C preprocessor "/lib/cpp" fails sanity check
       > See 'config.log' for more details
       > configure: error: ./configure failed for mingw-w64-crt
       For full logs, run:
         nix log /nix/store/v7gh7yhipvi4lsi56h5b90sc91sffk3l-mingw-w64-13.0.0.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.69, NixOS, 25.11 (Xantusia), 25.11.20260209.2db38e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/xjfwvxs11yk0czdflmrn1adws3fzx4a1-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/493660
