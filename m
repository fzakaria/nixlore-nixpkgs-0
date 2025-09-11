From: "BrentBaileyPhD" <BrentBaileyPhD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pitivi: Unable to install using "sudo nixos-rebuild switch"
Date: Thu, 11 Sep 2025 00:47:37 +0000
Message-ID: <441923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441923
X-GitHub-Login: BrentBaileyPhD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

After adding pitivi to the systemPackages portion of my configutation.nix file and running "sudo nixos-rebuild switch", the installation starts until:
  [220/3430] Building CXX object CMakeFiles/magma.dir/src/zlatrd.cpp.o
At which time the computer becomes non-responsive to inputs (though I can see the HDD light flashing.
After a couple of minutes, the terminal goes blank and a pop-up appears stating
  Close Tab?
  A command is still running, closing this tab will kill it and may lead to unexpected outcomes
  "sudo nixos-rebuild switch"
  'cancel"  "close"

wait until no nixos* processes are running anymore, but pitivi did not install 

### Steps to reproduce

1.  Add pitivi to configuration.nix
2. . run "sudo nixos-rebuild switch"

### Expected behaviour

pitivi installed

### Screenshots

![Image](https://github.com/user-attachments/assets/93d8e0a1-2c81-4946-a9ee-b5a612f962dd)

![Image](https://github.com/user-attachments/assets/d296bc44-b055-4583-bfef-b3b6634ddeed)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.85, NixOS, 24.11 (Vicuna), 24.11.716389.c570c1f53044`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


### Notify maintainers

@Aleksanaa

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
GitHub: https://github.com/NixOS/nixpkgs/issues/441923
