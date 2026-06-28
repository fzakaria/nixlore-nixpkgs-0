From: "eureka-cpu" <eureka-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wl-clipboard: fails to build on aarch64-darwin
Date: Sun, 28 Jun 2026 21:37:03 +0000
Message-ID: <536453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536453
X-GitHub-Login: eureka-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`wl-clipboard` has `aarch64-darwin` as a supported platform via the `unix` attribute here: https://github.com/NixOS/nixpkgs/commit/11fc036357c11d5a09d1a8e93c6a62c604febab1

However, its inputs do not, such as the `wayland` protocol. This means in order to build the package you must allow unsupported systems.

### Steps to reproduce

Add `wl-clipboard` to an expression and build on aarch64-darwin

### Expected behaviour

Either wl-clipboard builds on aarch64-darwin if it is truly supported, or it is removed as a supported platform.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

Not relevant

### Notify maintainers
@wegank
@dywedir 
@kashw2 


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
GitHub: https://github.com/NixOS/nixpkgs/issues/536453
