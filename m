From: "lpn256" <lpn256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libjxl/jpegli: File conflict for 'benchmark_xl'
Date: Fri, 19 Jun 2026 23:28:22 +0000
Message-ID: <533459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533459
X-GitHub-Login: lpn256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Trying to install JPEGli and JXL simultaneously results in this:
```
warning: name collision in input Nix expressions, skipping '/nix/store/25495f3ync6jjqi5yfsi1qwiq1fqjmgb-nixos-26.05.1550.bd0ff2d3eac2/nixos'
installing 'libjxl-0.11.2'
building '/nix/store/x6p2l993r5y2zd1pgsn2cvy570gvm3w7-user-environment.drv'...
error: Unable to build profile. There is a conflict for the following files:

         "/nix/store/2nv1c54cxjq9xaxx48jpf4s215114l06-jpegli-0-unstable-2026-04-30/bin/benchmark_xl"
         "/nix/store/nlqixlvl4r8yj4hv0j932gchndvxpzks-libjxl-0.11.2/bin/benchmark_xl"
error: Cannot build '/nix/store/x6p2l993r5y2zd1pgsn2cvy570gvm3w7-user-environment.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/cymvcfz1857l26f71ma65gk2l2cayxhp-user-environment
       Last 4 log lines:
       > error: Unable to build profile. There is a conflict for the following files:
       >
       >          "/nix/store/2nv1c54cxjq9xaxx48jpf4s215114l06-jpegli-0-unstable-2026-04-30/bin/benchmark_xl"
       >          "/nix/store/nlqixlvl4r8yj4hv0j932gchndvxpzks-libjxl-0.11.2/bin/benchmark_xl"
       For full logs, run:
         nix log /nix/store/x6p2l993r5y2zd1pgsn2cvy570gvm3w7-user-environment.drv
```
Full logs the same.

### Steps to reproduce

Try to install JPEGli and libJXL consecutively.

### Expected behaviour

Non-collision of binaries, JPEGli probably shouldn't include benchmark_xl.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.34, NixOS, 26.05 (Yarara), 26.05.20260608.bd0ff2d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/vlq3lnsh2xij0d9blab16pq0sr09z4nl-source`

```

### Notify maintainers

@nh2 @jwillikers @leiserfg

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
GitHub: https://github.com/NixOS/nixpkgs/issues/533459
