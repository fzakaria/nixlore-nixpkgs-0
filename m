From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python314Packages.lerobot: `error: tensorflow-bin: unsupported configuration: x86_64-linux_314`
Date: Thu, 02 Jul 2026 13:00:27 +0000
Message-ID: <537794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537794
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Executing `nix shell stable#python314Packages.lerobot` gives me the following error message:

```nix
error:
       … while evaluating the attribute 'drvPath'
         at /nix/store/lff22h6g4kvy848a7z8prfb0cgmy2hgy-source/lib/customisation.nix:427:7:
          426|     // {
          427|       drvPath =
             |       ^
          428|         assert condition;

       … while evaluating the attribute 'drvPath'
         at /nix/store/lff22h6g4kvy848a7z8prfb0cgmy2hgy-source/lib/customisation.nix:427:7:
          426|     // {
          427|       drvPath =
             |       ^
          428|         assert condition;

       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: tensorflow-bin: unsupported configuration: x86_64-linux_314

       note: trace involved the following derivations:
       derivation 'python3.14-lerobot-0.5.1'
       derivation 'python3.14-gymnasium-1.3.0'
       derivation 'python3.14-flax-0.12.7'
       derivation 'python3.14-keras-3.14.1'
       derivation 'python3.14-tf-keras-2.21.0'
       derivation 'python3.14-tensorflow-2.21.0'
```

### Steps to reproduce

Execute `nix shell stable#python314Packages.lerobot`.

### Expected behaviour

No error should occur.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05.20260528.ec942ba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/tornax/.config/nix/nix.conf:/home/tornax/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/tornax/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/tornax/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/tornax/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/tornax/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/hmqgwax4s290mg1mi1g9vbabyjckr0db-lix-2.94.2/share`
 - nixpkgs: `/nix/store/lff22h6g4kvy848a7z8prfb0cgmy2hgy-source`



### Notify maintainers

@GaetanLepage 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/537794
