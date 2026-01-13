From: "senorsmile" <senorsmile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdm.autoSuspend = false does not disable suspending
Date: Tue, 13 Jan 2026 20:55:35 +0000
Message-ID: <479809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479809
X-GitHub-Login: senorsmile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The option `services.displayManager.gdm.autoSuspend` should disable GDM from suspending the system.  However, it seems to have no effect. 

I believe it used to work in 25.05.  

This seems to be a recurrence of https://github.com/NixOS/nixpkgs/issues/100390.  

### Steps to reproduce

Enable GDM:
```
services.displayManager.gdm.enable = true;
```

Disable auto suspend:
```
services.displayManager.gdm.autoSuspend
```

Do not log in. 
Just wait at the GDM login screen for some time (30 minutes?) and verify the machine suspends.  

### Expected behaviour

Being at the GDM login screen does NOT suspend the system. 

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.20251229.89dbf01`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(ssmiley): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/y3p1ygj2s5z3q2rs06adfbpgr5jz8yfj-rv4z0vd7v0pkadinxd1c1xmd4b850ldr-source`
```

### Notify maintainers

@NixOS/gnome

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/479809
