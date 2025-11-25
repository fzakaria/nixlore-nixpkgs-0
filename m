From: "chungyinleo" <chungyinleo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: librewolf 144.0.2-1: building locally
Date: Tue, 25 Nov 2025 20:36:32 +0000
Message-ID: <465052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465052
X-GitHub-Login: chungyinleo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

librewolf 144.0.2-1 is being built locally and failed when it is added to a flake based configuration.
I have tested setting `programs.librewolf.enable = true;` in home manager and adding librewolf to `environment.systemPackages`.
I have not tested adding librewolf to system packages in a non-flake based configuration.

`nix shell nixpkgs#librewolf` starts a build of version `144.0.2-1` locally, but
`nix-shell -p librewolf` works as intended, and inside the shell, `librewolf --version` shows the same version `144.0.2-1`

Edit: `nix-shell -p librewolf` also starts a build now after a reboot

### Steps to reproduce

`nix shell nixpkgs#librewolf`

### Expected behaviour

Use the cached librewolf build

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 25.11 (Xantusia), 25.11.20251124.5ae3b07`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/lrp7nzx3k8myna6hr9vz0liqmqxmkysk-source`



### Notify maintainers

@squalus @DominicWrege @fpletz @LordGrimmauld

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/465052
