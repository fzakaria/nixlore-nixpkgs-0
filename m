From: "aqxa1" <aqxa1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/wivrn: wivrn-server --systemd option appears to have been removed from upstream program
Date: Wed, 21 Jan 2026 02:11:35 +0000
Message-ID: <482152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482152
X-GitHub-Login: aqxa1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The `wivrn` service module calls 'wivrn-server' with '--systemd' option, but that appears to have been removed from the program:

journalctl --user-unit wivrn:

```
wivrn-server[1265944]: The following argument was not expected: --systemd
```

which was confirmed by checking the output of `wivrn-server --help`, showing the option doesn't exist.

### Steps to reproduce

- Install and enable `services.wivrn`
- Check `journalctl --user-unit wivrn` which logs the missing option, showing that the unit failed to launch

### Expected behaviour

wivrn systemd unit launches successfully

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.5, NixOS, 26.05 (Yarara), 26.05.20260116.e4bae1b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/kfcxqcxb9hcq6x33sg4cmwakbb1ifwg9-source`

### Notify maintainers

@PassiveLemon 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/482152
