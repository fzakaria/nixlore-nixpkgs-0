From: "xiaguangbo" <xiaguangbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vmware-workstation Segmentation fault
Date: Fri, 29 Aug 2025 18:01:52 +0000
Message-ID: <438338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438338
X-GitHub-Login: xiaguangbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

gnome cannot clik open vmware, terminal run vmware report error

### Steps to reproduce

1. via broadcom download vmware....bundle
2. `chmod +x VMware-Workstation-Full-17.6.4-24832109.x86_64.bundle`
3. `configuration.nix` change, ```environment.systemPackages = with pkgs; [... vmware-workstation];```
4. `nix-store --add-fixed sha256 VMware-Workstation-Full-17.6.4-24832109.x86_64.bundle`
5. `sudo nixos-rebuild switch`
6. open vmware

### Expected behaviour

vmware can work

### Screenshots

_No response_

### Relevant log output

```console
[xiaguangbo@nixos:/etc/nixos]$ vmware
/run/current-system/sw/bin/vmware: line 54:  6132 Segmentation fault      (core dumped) "$BINDIR"/vmware-modconfig --appname="VMware Workstation" --icon="vmware-workstation"
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.3, NixOS, 25.05 (Warbler), 25.05.20250828.84c26d6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/7qy3v9bgv8jjxxsq9k27ywl559sv2h26-source`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/438338
