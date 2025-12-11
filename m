From: "Sammyalhashe" <Sammyalhashe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix: Raspberry Pi incorrectly giving aarch64 assertion for a raspberrypi3b+.
Date: Thu, 11 Dec 2025 18:26:26 +0000
Message-ID: <469940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469940
X-GitHub-Login: Sammyalhashe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I am attempting to configure a raspberry pi 3b+ (which has aarch64-linux support). And the assertion:

```
Only Raspberry Pi >= 3 supports aarch64
```
Considering the pi that I'm using does satisfy the requirement of the assertion, something must be wrong with the `cfg` option in the module

### Steps to reproduce

```nix
boot.loader.raspberryPi.enable = true
```

this is all it takes for this assertion to throw it seems

### Expected behaviour

I expect this assertion to not throw for raspberry pi 3b+

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
- system: `"aarch64-linux"`
- host os: `Linux 5.4.79, NixOs, 21.03pre262561.581232454fd (0kapi)`
- multi-user?: `yes`
- version: `nix-env (Nix) 2.3.10`
- channels (root): `"21.03pre262561.581232454fd"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


### Notify maintainers

@wizeman 
@tkerber 
@lopsided98 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/469940
