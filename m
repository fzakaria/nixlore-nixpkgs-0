From: "AGN907" <AGN907@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.beautifulsoup4
Date: Tue, 12 May 2026 14:16:11 +0000
Message-ID: <519442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519442
X-GitHub-Login: AGN907
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

```console
nix build nixpkgs#python313Packages.beautifulsoup4
```

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Cannot build '/nix/store/j1y1ra5rkwv87q2khzcg8hia5djf7b75-?id=55f655ffb7ef03bdd1df0f013743831fe54e3c7a.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/gnfa96jn6lkhl9p6nxii80wlakbcy2qx-?id=55f655ffb7ef03bdd1df0f013743831fe54e3c7a
       Last 17 log lines:
       > structuredAttrs is enabled
       >
       > trying https://git.launchpad.net/beautifulsoup/patch/?id=55f655ffb7ef03bdd1df0f013743831fe54e3c7a
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 503
       > Warning: Problem : HTTP error. Will retry in 1 second. 3 retries left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 503
       > Warning: Problem : HTTP error. Will retry in 2 seconds. 2 retries left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 503
       > Warning: Problem : HTTP error. Will retry in 4 seconds. 1 retry left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 503
       > error: cannot download ?id=55f655ffb7ef03bdd1df0f013743831fe54e3c7a from any mirror
       For full logs, run:
         nix log /nix/store/j1y1ra5rkwv87q2khzcg8hia5djf7b75-?id=55f655ffb7ef03bdd1df0f013743831fe54e3c7a.drv
error: Cannot build '/nix/store/g7bb73yirgsal0d2x7zr24ln51fy8s05-python3.13-beautifulsoup4-4.14.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/lfyj7dl3k4br554w2mwi3syiscr6qjrj-python3.13-beautifulsoup4-4.14.3-doc
         /nix/store/n33nzfqd79y3nzphc0hky3g4lbyybmlb-python3.13-beautifulsoup4-4.14.3-dist
         /nix/store/yjb4q2r7br7ks1vkcablpzayvdcp517m-python3.13-beautifulsoup4-4.14.3
error: Build failed due to failed dependency
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.26, NixOS, 26.05 (Yarara), 26.05.20260507.68a8af9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/k9vhpm9h441jhhxz6zbadbxk7y4x1kgr-source`

### Notify maintainers

Package has no maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/519442
