From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dsniff
Date: Sun, 07 Dec 2025 12:54:18 +0000
Message-ID: <468669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468669
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Steps to reproduce

```
nix-shell -p dsniff
```

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
building '/nix/store/8y3iagnvd0acjpr00lrv91h43c3swgsa-libpcap-1.10.5.drv'...
error: Cannot build '/nix/store/mzvqrr7rl29zv3grhgy1ham1p1196a6v-libnet-1.3.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/zn2b1kixh36ksl0k65gqjbv91lw43ipf-libnet-1.3
error: Cannot build '/nix/store/a0qc5g6bichas9yv0aq7lpkslxlx07bh-dsniff-2.4b1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/sbrq3g4jfsk7yy5a9b9qhnzhnwi6ijmz-dsniff-2.4b1
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.59, NixOS, 26.05 (Yarara), 26.05pre903292.2fad6eac6077`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/nddwf60xb1qav58zjn0jzlxyv94x4bjp-nixos/nixos`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)
@symphorien 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/468669
