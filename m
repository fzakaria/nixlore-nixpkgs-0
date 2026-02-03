From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.merkuro: Default binary is wrong
Date: Tue, 03 Feb 2026 11:56:35 +0000
Message-ID: <486543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486543
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Running the package fails with a `No such file or directory` error:

```bash
$ nix run nixpkgs\#kdePackages.merkuro
error: unable to execute '/nix/store/vqmavv37lmb001cln5dcyfvpsb15g9wb-merkuro-25.12.1/bin/merkuro': No such file or directory
```

Available binaries are
  - `merkuro-calendar`
  - `merkuro-contact`
  - `merkuro-mail`

### Steps to reproduce

Run the package using `nix run`.

### Expected behaviour

No default binary of one of calendar, contact or mail gets executed

### Screenshots

_No response_

### Relevant log output

```console
error: unable to execute '/nix/store/vqmavv37lmb001cln5dcyfvpsb15g9wb-merkuro-25.12.1/bin/merkuro': No such file or directory
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.7, NixOS, 26.05 (Yarara), 26.05.20260126.bfc1b8a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/12azrzlywd7jmsg1q9n4dpqqgb33p2wl-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/486543
