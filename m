From: "ilovelinux" <ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pcsclite: `pcsc-spy` is not referencing the Python interpreter correctly.
Date: Sat, 29 Aug 2026 12:01:33 +0000
Message-ID: <557676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557676
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When I execute `pcsc-spy` command, I can't run it.

Workaround: `python $(which pcsc-spy)`

### Steps to reproduce

```console
$ nix-shell -p pcsclite
$ pcsc-spy
bash: /nix/store/200bnf9a95mzfaqz7xzg7cy9zl2r5rf8-pcsclite-2.4.1-dev/bin/pcsc-spy: /usr/bin/python3: bad interpreter: No such file or directory
```

### Expected behaviour

I expect to run successfully.

### Screenshots

_No response_

### Relevant log output

```console
See above
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.0, NixOS, 26.11 (Zokor), 26.11.20260826.9fbb54b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ww3132d3ajq53n9xx2s8mic73jk91j4r-source`

### Notify maintainers

@anthonyroussel 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/557676
