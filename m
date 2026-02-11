From: "KucharczykL" <KucharczykL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obsidian: Error: Command "--ozone-platform=wayland" not found
Date: Wed, 11 Feb 2026 07:45:54 +0000
Message-ID: <489339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489339
X-GitHub-Login: KucharczykL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The latest version of Obsidian (1.12.0+) added a CLI interface (https://help.obsidian.md/cli). When running any Obsidian CLI commands, I get an error:

```
2026-02-11 07:38:12 Loading updated app package /home/user/.config/obsidian/obsidian-1.12.1.asar
Error: Command "--ozone-platform=wayland" not found. It may require a plugin to be enabled.
```

It seems that the wrapper used in NixOS fails to pass the arguments to Electron, instead passing them to Obsidian CLI.

I am aware that the latest version packaged in NixOS is 1.11.5, but this will have to be resolved whenever the NixOS package is updated.

### Steps to reproduce

1. Update to Obsidian 1.12.0 or newer
2. Run a command, for example "obsidian help"
3. See error

### Expected behaviour

Obsidian CLI correctly accepts CLI commands

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.69, NixOS, 26.05 (Yarara), 26.05.20260208.d6c7193`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05"`
 - nixpkgs: `/nix/store/gnf2ayqhb31qvgh1s9mg3aqaj9378cg7-source`

### Notify maintainers

@AtilaSaraiva @ConradMearns @zaninime @qbit @kashw2 @w-lfchen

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
GitHub: https://github.com/NixOS/nixpkgs/issues/489339
