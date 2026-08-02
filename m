From: "MaddyGuthridge" <MaddyGuthridge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libfprint-2-tod1-goodix
Date: Sun, 02 Aug 2026 18:28:23 +0000
Message-ID: <548503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548503
X-GitHub-Login: MaddyGuthridge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

Attempt to install package. In my case, it is added by [nixos-hardware](https://github.com/NixOS/nixos-hardware/blob/master/dell/xps/15-9500/default.nix#L22).

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
structuredAttrs is enabled
exporting https://git.launchpad.net/~oem-solutions-engineers/libfprint-2-tod1-goodix/+git/libfprint-2-tod1-goodix (rev 882735c6366fbe30149eea5cfd6d0ddff880f0e4) into /nix/store/l6hcp764qg5yaqxinbrjdbw5cwzjv1ad-libfprint-2-tod1-goodix-882735c
Initialized empty Git repository in /nix/store/l6hcp764qg5yaqxinbrjdbw5cwzjv1ad-libfprint-2-tod1-goodix-882735c/.git/
fatal: unable to access 'https://git.launchpad.net/~oem-solutions-engineers/libfprint-2-tod1-goodix/+git/libfprint-2-tod1-goodix/': Failed to connect to git.launchpad.net:443 after 135146 ms: Could not connect to server
fatal: unable to access 'https://git.launchpad.net/~oem-solutions-engineers/libfprint-2-tod1-goodix/+git/libfprint-2-tod1-goodix/': Failed to connect to git.launchpad.net:443 after 135158 ms: Could not connect to server
ERROR: `git fetch' failed.
This might be due to the dumb transfer protocol not supporting shallow fetch or no-tag cloning. Trying with `--tags' and without `--depth=1'...
fatal: unable to access 'https://git.launchpad.net/~oem-solutions-engineers/libfprint-2-tod1-goodix/+git/libfprint-2-tod1-goodix/': Could not resolve host: git.launchpad.net
Unable to checkout 882735c6366fbe30149eea5cfd6d0ddff880f0e4 from https://git.launchpad.net/~oem-solutions-engineers/libfprint-2-tod1-goodix/+git/libfprint-2-tod1-goodix.
```
### Additional context

It seems that git.launchpad.net is down. Since this driver is [listed as](https://launchpad.net/libfprint-2-tod1-goodix) GPLv3, is there a reason why NixOS doesn't seem to build it in Hydra? At least I presume it isn't built by Hydra.... I get an error 500 when I try to search for it.

https://github.com/user-attachments/assets/014c20f5-502a-483c-906a-b9cd404ab6ef

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.4, NixOS, 26.05 (Yarara), 26.05.5984.597283ad8aa0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05, nixos-25.11-25.11, nixos-unstable"`
 - nixpkgs: `/nix/store/slnkcqkj6vp79m0i62rcc0k6zk2r8igz-nixos-26.05/nixos`

### Notify maintainers

Seemingly no maintainers :(

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/548503
