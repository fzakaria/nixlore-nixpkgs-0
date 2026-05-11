From: "JMarianoIFSTTAR" <JMarianoIFSTTAR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rstudio: [:FATAL:sandbox/linux/suid/client/setuid_sandbox_host.cc:166]
Date: Mon, 11 May 2026 15:15:50 +0000
Message-ID: <519054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519054
X-GitHub-Login: JMarianoIFSTTAR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

rstudio crashes.
`LANG=C rstudio 
[320578:0511/171310.759441:FATAL:sandbox/linux/suid/client/setuid_sandbox_host.cc:166] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. You need to make sure that /nix/store/zjnwvagxv26bmv65cv5hjhf5zwagrfwz-electron-39.8.9/libexec/electron/chrome-sandbox is owned by root and has mode 4755.
`

### Steps to reproduce

Just trying this
`nix-env -iA nixpkgs.rstudio

replacing old 'rstudio-2026.04.0+526'

installing 'rstudio-2026.04.0+526'
`

### Expected behaviour

Rstudio displaying graphical interface (?)

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

`- system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-1020-oem, Ubuntu, 24.04.4 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35pre20260407_a37db9d2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/mi1ks9yjj22pz4zirwy152lsdsmlmprh-nixpkgs/nixpkgs`

`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/519054
