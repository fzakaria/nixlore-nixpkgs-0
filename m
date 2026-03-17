From: "xaiyadev" <xaiyadev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: enpass
Date: Tue, 17 Mar 2026 13:44:34 +0000
Message-ID: <500724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500724
X-GitHub-Login: xaiyadev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

- try building this package

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/b08ycr1shrszb242xmzqzw81vsbq5vmn-enpass_6.11.6.1833_amd64.deb.drv' failed with exit code 1;
       last 18 log lines:
       > structuredAttrs is enabled
       >
       > trying https://apt.enpass.io/pool/main/e/enpass/enpass_6.11.6.1833_amd64.deb
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download enpass_6.11.6.1833_amd64.deb from any mirror
       For full logs, run:
         nix log /nix/store/b08ycr1shrszb242xmzqzw81vsbq5vmn-enpass_6.11.6.1833_amd64.deb.drv
error: 1 dependencies of derivation '/nix/store/i9ykll5h06bjbakcpm9h6ymh7dfdfzl1-enpass-6.11.6.1833.drv' failed to build
```

### Additional context

Enpass updated their signing key as of 6.11.13, this could have also todo with this error.

If you try getting that package through an url, you also get a 404

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.6, NixOS, 26.05 (Yarara), 26.05.20260313.fef542e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/xaiya/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/xaiya/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/xaiya/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/xaiya/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/0zqbw17irvj0c71wn6cjbmcg2v04gzvd-lix-2.94.0/share`
 - nixpkgs: `/nix/store/9gzg2fi1yngq6ibmvzilvgswpvbmg907-source`

### Notify maintainers

@ewok-old @dritter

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
GitHub: https://github.com/NixOS/nixpkgs/issues/500724
