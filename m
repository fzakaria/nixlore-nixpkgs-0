From: "aniketd" <aniketd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flow-control: fails patchPhase
Date: Tue, 10 Feb 2026 17:10:21 +0000
Message-ID: <489144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489144
X-GitHub-Login: aniketd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`nix-shell -p flow-control` fails.

### Steps to reproduce

`nix-shell -p flow-control`

### Expected behaviour

Command should succeed with flow-control executable available on PATH.

### Screenshots

_No response_

### Relevant log output

```console
building '/nix/store/dhhbb3ivd5zxy840w4jy5cvdwv5w59p7-zig-packages.drv'...
building '/nix/store/kqqpa1y4vjj0cyv7y8y7cr01s7xqz08i-flow-control-0.6.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/3mdwa09ia3hpzsd1lygmdx1jd5wiq0dv-source
source root is source
Running phase: patchPhase
ln: failed to create symbolic link '/p': Permission denied
error: Cannot build '/nix/store/kqqpa1y4vjj0cyv7y8y7cr01s7xqz08i-flow-control-0.6.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/4pd6a2vqmkng78657k4ind0m8x4lk8cw-flow-control-0.6.0
       Last 5 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/3mdwa09ia3hpzsd1lygmdx1jd5wiq0dv-source
       > source root is source
       > Running phase: patchPhase
       > ln: failed to create symbolic link '/p': Permission denied
       For full logs, run:
         nix log /nix/store/kqqpa1y4vjj0cyv7y8y7cr01s7xqz08i-flow-control-0.6.0.drv

❯ nix log /nix/store/kqqpa1y4vjj0cyv7y8y7cr01s7xqz08i-flow-control-0.6.0.drv

Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/3mdwa09ia3hpzsd1lygmdx1jd5wiq0dv-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
ln: failed to create symbolic link '/p': Permission denied
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.69, NixOS, 26.05 (Yarara), 26.05.20260208.d6c7193`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/gnf2ayqhb31qvgh1s9mg3aqaj9378cg7-source`

### Notify maintainers

@genga898 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/489144
