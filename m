From: "chrisheib" <chrisheib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: smartgit
Date: Tue, 01 Dec 2026 19:07:30 +0000
Message-ID: <596224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596224
X-GitHub-Login: chrisheib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

Add smartgit to system packages. Can't build due to the mirror not being up anymore (see #395874, #225278)

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
smartgit-linux-22_1_8.tar.gz> error: cannot download smartgit-linux-22_1_8.tar.gz from any mirror
error: Cannot build '/nix/store/l4j7x14dghzw74l40m81jycnvzalkl6s-smartgit-linux-22_1_8.tar.gz.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/1pr5cdgwk3kd2jb3as0qh0pmgz0vk4ff-smartgit-linux-22_1_8.tar.gz
       Last 20 log lines:
       >
       > trying https://download.smartgit.dev/smartgit/archive/smartgit-linux-22_1_8.tar.gz
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.5, NixOS, 26.11 (Zokor), 26.11.20261121.2786a2a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/p5sq2bv7s7s6w77f8m8a8w0kzh76pdip-source`

### Notify maintainers

@jraygauthier @tmssngr 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/596224
