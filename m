From: "Tracachang" <Tracachang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bitcoind-knots Version: 29.2.knots20251010: Failed to start bitcoind.service
Date: Sun, 26 Oct 2025 00:40:23 +0000
Message-ID: <455675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455675
X-GitHub-Login: Tracachang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Hello,

Bitcoind knots fails to start bitcoind.service:

Oct 24 02:20:51 nixos systemd[1]: Starting bitcoind.service...
Oct 24 02:20:51 nixos bitcoind[1431]: /nix/store/0a7kq2rq8jnfdmlyyyji0q2rlg3fah8i-bitcoind-knots-29.2.knots20251010/bin/bitcoind: error while loading shared libraries: libsodium.so.26: cannot open shared object file: No such file or directory
Oct 24 02:20:51 nixos systemd[1]: bitcoind.service: Main process exited, code=exited, status=127/n/a
Oct 24 02:20:51 nixos systemd[1]: bitcoind.service: Failed with result 'exit-code'.
Oct 24 02:20:51 nixos systemd[1]: Failed to start bitcoind.service.

### Steps to reproduce

Just updated to the latest knots version

### Expected behaviour

to start bitcoind.service

### Screenshots

_No response_

### Relevant log output

```console
Oct 24 02:20:51 nixos systemd[1]: Starting bitcoind.service...
Oct 24 02:20:51 nixos bitcoind[1431]: /nix/store/0a7kq2rq8jnfdmlyyyji0q2rlg3fah8i-bitcoind-knots-29.2.knots20251010/bin/bitcoind: error while loading shared libraries: libsodium.so.26: cannot open shared object file: No such file or directory
Oct 24 02:20:51 nixos systemd[1]: bitcoind.service: Main process exited, code=exited, status=127/n/a
Oct 24 02:20:51 nixos systemd[1]: bitcoind.service: Failed with result 'exit-code'.
Oct 24 02:20:51 nixos systemd[1]: Failed to start bitcoind.service.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.54, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/var/src/nixpkgs`

### Notify maintainers

@prusnak @mmahut 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/455675
