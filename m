From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iperf3: error:1C80006A:Provider routines::output buffer too small (aarch64)
Date: Mon, 03 Nov 2025 13:27:23 +0000
Message-ID: <458094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458094
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

It's impossible to connect to iperf3 server with enabled authorization due to some openssl incompatibility

```
error:1C80006A:Provider routines::output buffer too small
Connecting to host o1.7mind.io, port 5201
Reverse mode, remote host o1.7mind.io is sending
iperf3: error - test authorization failed
```

### Steps to reproduce

1) Configure iperf3 server this way and try to connect the client: https://github.com/7mind/nix-config/blob/69364b8f76f8745cdea04e04372ddde2fbbc282e/modules/nixos/iperf.nix#L4
2) Try to connect to it like `iperf --username "iperf-user" --rsa-public-key-path "/run/agenix/iperf-public-key" -c host.tld -R`


### Expected behaviour

iperf test starts

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.15.11, NixOS, 25.11 (Xantusia), 25.11.20251023.de79463`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/jbjpzwqzf0vq989s6y302jy1dff4z321-source`

### Notify maintainers

@fpletz 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/458094
