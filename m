From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: screen goes very dim when brightness is at 100%
Date: Wed, 12 Aug 2026 08:32:34 +0000
Message-ID: <551783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551783
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When going to 100% brightness, my Framework 16 laptop screen becomes dim. It goes back to very bright at 95%.

I did make a firmware update at the same time (shouldn’t have, yes, I know), but I rebooted in an old nixos generation and couldn’t reproduce the problem, so I assume it is not a firmware issue, but a kernel one. Last working revision is 26.05.20260719.fd14620 (linux-6.18.39). It got broken in 26.05.20260807.ee48b14 (linux-6.18.43).

Also, after initially posted this on the framework discourse, one user said that [they experience the same thing on a non-framework laptop](https://community.frame.work/t/screen-goes-very-dim-when-reaching-100-brightness/84042/2), pointing to something like the kernel or the DE. 

### Steps to reproduce

Set the brightness to 100%.

### Expected behaviour

The screen is very bright, but it goes very dim instead. Setting at 95% makes it very bright again.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.43, NixOS, 26.05 (Yarara), 26.05.20260807.ee48b14`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/pp7zwc5rgr560qp2h2zjayln1mca7ywm-source`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/551783
