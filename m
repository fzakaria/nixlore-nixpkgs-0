From: "rossmeier" <rossmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: drawio: Fix LICENSE (remove unfree)
Date: Wed, 27 May 2026 20:38:58 +0000
Message-ID: <525002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525002
X-GitHub-Login: rossmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

With release https://github.com/jgraph/drawio/commit/81a267568da862d3c99970758c09a8e768dea973, the mentioned part in the README   [https://github.com/NixOS/nixpkgs/blob/64c08a7ca051951c8eae34e3e3cb1e202fe36786/pkgs/by-name/dr/drawio/package.nix#L134] has vanished and been replaced with a pure reference to Apache 2.0.
In my understanding, this should warrant removing the unfree license tag.

### Steps to reproduce

Look at the LICENSE or try building the package with unfree packages disabled

### Expected behaviour

License is Apache 2.0, package does not require allow unfree to build

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

-

### Notify maintainers


@DarkOnion0 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/525002
