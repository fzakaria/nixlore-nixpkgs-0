From: "FriederHannenheim" <FriederHannenheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/fish: Cannot build fish_patched-completion-generator.drv
Date: Sun, 31 May 2026 09:21:31 +0000
Message-ID: <526265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526265
X-GitHub-Login: FriederHannenheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

I'm upgrading my system to 26.05 and the build fails with this error.

```
error: Cannot build '/nix/store/b4vdfzfwyk1mr8jmv248hjifb45wkd1k-fish_patched-completion-generator.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/q1ikjmxlbfwjfsfzmq49py32zs73kicf-fish_patched-completion-generator
       Last 8 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/gdlvizwr80wwccx2v39h2as02rs0d1nb-fish-4.7.1/share/fish/tools/create_manpage_completions.py
       > source root is .
       > Running phase: patchPhase
       > applying patch /nix/store/yiwb1xal4ijpdm8rjgj450aw74igd5qf-fish_completion-generator.patch
       > patching file create_manpage_completions.py
       > Hunk #1 FAILED at 879.
       > 1 out of 1 hunk FAILED -- saving rejects to file create_manpage_completions.py.rej
       For full logs, run:
         nix log /nix/store/b4vdfzfwyk1mr8jmv248hjifb45wkd1k-fish_patched-completion-generator.drv
error: Cannot build '/nix/store/93jgg8ar1pd7lhsf681wxiwrm4qjgfbk-X11-fonts_fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5yzn6wcczbmicsm54na8q4c56b7d06wp-X11-fonts_fish-completions
error: Cannot build '/nix/store/pwk0a9px53a2cfnmywmrg0i5n84says2-system_fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/g68za1vwzyxgc8wlw0z5fwpqszj8r6gz-system_fish-completions


### Steps to reproduce

set `fish.enable = true` and rebuild on 26.05

### Expected behaviour

Build works

### Screenshots

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/gdlvizwr80wwccx2v39h2as02rs0d1nb-fish-4.7.1/share/fish/tools/create_manpage_completions.py
source root is .
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/yiwb1xal4ijpdm8rjgj450aw74igd5qf-fish_completion-generator.patch
patching file create_manpage_completions.py
Hunk #1 FAILED at 879.
1 out of 1 hunk FAILED -- saving rejects to file create_manpage_completions.py.rej
```

### Additional context

├───nixpkgs: github:NixOS/nixpkgs/ec942ba042dad5ef097e2ef3a3effc034241f011?narHash=sha256-R5nauXyqyfRUFiZycFFZdkF7wl6eaUpPLst35%2B2nJQY%3D (2026-05-28 12:39:19)


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.9, NixOS, 25.11 (Xantusia), 25.11.20260522.b77b3de`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - nixpkgs: `/nix/store/whpmnfw6wj42iy2r38i53kfiqd84mfw7-source`


### Notify maintainers

@llakala 
@SigmaSquadron 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/526265
