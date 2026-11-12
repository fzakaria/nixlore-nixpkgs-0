From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/ensure-wrapper-integrity: why it applies to pkgs.writeShellApplication??
Date: Thu, 12 Nov 2026 06:43:16 +0000
Message-ID: <587047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587047
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

After update, I get this

```text
ensure-wrapper-integrity> Checking that Nix store paths of all wrapped programs exist and are ELF executables... FAIL
ensure-wrapper-integrity> The target executable /nix/store/ckxmq7kliww8bpzriwmkkik6lh63k4dh-notify-system/bin/notify-system is not an ELF! This is a security risk.
ensure-wrapper-integrity> Script wrappers (e.g. bash or python) are commonly susceptible to dangerous env var injections.
```

but `notify-system` is not a security wrapper! Just a `pkgs.writeShellApplication`! Which can't be a script?..

### Steps to reproduce

Use nixos

### Expected behaviour

Werks

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

I can't switch to that new version so no info

### Notify maintainers

You did this? @GrimmTheShrimp 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/587047
