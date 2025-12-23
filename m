From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [staging-next] Eval failure: pretix
Date: Tue, 23 Dec 2025 15:37:20 +0000
Message-ID: <473606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473606
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix build nixpkgs/staging-next#pretix

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
$ nix build nixpkgs/staging-next#pretix     error:
       … while evaluating the attribute 'drvPath'
         at /nix/store/8z6d3mcqh31dzjmay08khy7ahccrh1r8-source/lib/customisation.nix:446:7:
          445|     // {
          446|       drvPath =
             |       ^
          447|         assert condition;

       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: django-4.2.27 not supported for interpreter python3.13

       note: trace involved the following derivations:
       derivation 'pretix-2025.10.1'
       derivation 'python3.13-pytest-django-4.11.1'
       derivation 'python3.13-django-configurations-2.5.1'
```

### Additional context

https://github.com/pretix/pretix/issues/5425

### System metadata


 - system: `"aarch64-linux"`
 - host os: `Linux 6.17.12, NixOS, 26.05 (Yarara), 26.05.20251222.bc37e2b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.0-pre20251217-dev_32d7c02
System type: aarch64-linux
Additional system types: 
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/yuka/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/yuka/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/yuka/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/yuka/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/j3fiv25jhkvjxlllfj0z6ss79zv55ngc-lix-2.95.0-pre20251217-dev_32d7c02/share`
 - nixpkgs: `/nix/store/06r1pjygdm05qx4yc0959zb9wvny1x2g-source`

### Notify maintainers

@mweinelt 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/473606
