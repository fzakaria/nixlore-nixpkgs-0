From: "Arcterus" <Arcterus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ivpn-service: doesn't seem to support PQC WireGuard connections
Date: Sat, 23 May 2026 14:43:49 +0000
Message-ID: <523386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523386
X-GitHub-Login: Arcterus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I noticed that my IVPN connection has "Quantum Resistance" marked as disabled. Regenerating the WireGuard keys doesn't fix it, and swapping servers also doesn't fix it. I looked into the package definition, and, unless I misunderstood something, it's not actually compiling and installing the `kem-helper` binary that's used for setting up the quantum resistant connections.

### Steps to reproduce

1. Set up a connection using either `ivpn` or `ivpn-ui`.
2. Look at the connection details in `ivpn-ui` or run `ivpn wgkeys` and check the output.
3. "Quantum Resistance" will be marked as disabled.

### Expected behaviour

IIUC quantum resistance should basically always be enabled now, so basically the opposite of the current behavior.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 7.0.8, NixOS, 26.05 (Yarara), 26.05.20260521.f83fc3c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/1hb1glkkpl6vjjpfrwzmvjyvhcyqfxfk-source`

### Notify maintainers

@kilyanni 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/523386
