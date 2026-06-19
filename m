From: "joinemm" <joinemm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/ly: Not possibe to define custom commands or labels
Date: Fri, 19 Jun 2026 11:30:41 +0000
Message-ID: <533271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533271
X-GitHub-Login: joinemm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

In ly config file, custom commands and labels are configured as separate ini sections.

https://github.com/fairyglade/ly/blob/master/res/config.ini#L417

Unless I'm misunderstanding something, it's not possible to add these to the `config.ini` that the ly module generates, as all settings are added verbatim under `globalSection`.

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/display-managers/ly.nix#L61

### Steps to reproduce

-

### Expected behaviour

Module option for declaring custom commands and labels, or alternatively `extraConfig` option to append raw text to the ini file.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

not relevant

### Notify maintainers

@zacharyarnaise @Vonfry 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/533271
