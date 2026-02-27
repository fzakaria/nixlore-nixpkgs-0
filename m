From: "jslight90" <jslight90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: omnissa-horizon-client: RTAV not working
Date: Fri, 27 Feb 2026 21:26:49 +0000
Message-ID: <494980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494980
X-GitHub-Login: jslight90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The RTAV feature of Horizon Client does not work with the package from nixpkgs.  Teams in the VDI is not able to Optimize the connection to offload A/V to the local device.

### Steps to reproduce

1. Add view-localhost entry to hosts file (view-localhost -> 127.0.0.1)
1. Install the omnissa-horizon-client package from nixpkgs
1. Run horizon-client
1. Login to a Windows VDI through horizon-client
1. Open Teams in the Windows VDI
1. Receive warning from Teams that it could not optimize the connection

### Expected behaviour

Teams should say the connection is optimized

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

The optimization works on other distros when installing the DEB or RPM packages available from Omnissa.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.3, NixOS, 25.11 (Xantusia), 25.11.6561.1267bb4920d0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"agenix, nixos-25.11"`
 - nixpkgs: `/nix/store/k7lxv12srafdbj7qwr89yhfwg0c7c1yq-nixos-25.11/nixos`

### Notify maintainers

@mhutter 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/494980
