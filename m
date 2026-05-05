From: "davidbgonz" <davidbgonz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kiro-cli: New terminal UI tries to install packages using bun
Date: Tue, 05 May 2026 13:05:42 +0000
Message-ID: <516857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516857
X-GitHub-Login: davidbgonz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

In the latest version of kiro-cli, the default UI was replaced with a new UI. When kiro-cli starts up with this new setting it tries to install dependency packages using bun. The work around for now is to pass the `--legacy-ui` argument, but something will need to be figured out for a permanent solution if users want to use the new default UI.

### Steps to reproduce

Having kiro-cli 2.2.0 installed, just running`kiro-cli` should trigger the message.

### Expected behaviour

The dependency packages should be prepackaged in the nix pkg.

### Screenshots

_No response_

### Relevant log output

```console
❯ kiro-cli
Could not start dynamically linked executable: /home/gonzalezd13/.local/share/kiro-cli/bun
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.3, NixOS, 26.05 (Yarara), 26.05.20260430.15f4ee4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - channels(root): `""`
 - nixpkgs: `/nix/store/wjfxdzblindbl9sp2hbwhi4iyh5jh348-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/516857
