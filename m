From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: evtest
Date: Tue, 30 Dec 2025 05:27:36 +0000
Message-ID: <475231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475231
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

build the src attribute

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/h3nm2xixxmgbjgzi7q3rvx0j3pinficv-evtest.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/nmhiz1cifr66q92xf6ccw964rdkl6qdj-evtest
       Last 22 log lines:
       > structuredAttrs is enabled
       > exporting git://anongit.freedesktop.org/evtest (rev refs/tags/evtest-1.36) into /nix/store/nmhiz1cifr66q92xf6ccw964rdkl6qdj-evtest
       > Initialized empty Git repository in /nix/store/nmhiz1cifr66q92xf6ccw964rdkl6qdj-evtest/.git/
       > fatal: unable to connect to anongit.freedesktop.org:
       > anongit.freedesktop.org[0: 131.252.210.161]: errno=Connection refused
       > anongit.freedesktop.org[1: 2610:10:20:722:a800:0:83fc:d2a1]: errno=Network is unreachable
       >
       > fatal: unable to connect to anongit.freedesktop.org:
       > anongit.freedesktop.org[0: 131.252.210.161]: errno=Connection refused
       > anongit.freedesktop.org[1: 2610:10:20:722:a800:0:83fc:d2a1]: errno=Network is unreachable
       >
       > fatal: unable to connect to anongit.freedesktop.org:
       > anongit.freedesktop.org[0: 131.252.210.161]: errno=Connection refused
       > anongit.freedesktop.org[1: 2610:10:20:722:a800:0:83fc:d2a1]: errno=Network is unreachable
       >
       > ERROR: `git fetch' failed.
       > This might be due to the dumb transfer protocol not supporting shallow fetch or no-tag cloning. Trying with `--tags' and without `--depth=1'...
       > fatal: unable to connect to anongit.freedesktop.org:
       > anongit.freedesktop.org[0: 131.252.210.161]: errno=Connection refused
       > anongit.freedesktop.org[1: 2610:10:20:722:a800:0:83fc:d2a1]: errno=Network is unreachable
       >
       > Unable to checkout refs/tags/evtest-1.36 from git://anongit.freedesktop.org/evtest.
       For full logs, run:
         nix log /nix/store/h3nm2xixxmgbjgzi7q3rvx0j3pinficv-evtest.drv
```

### Additional context

Looks like the src has been moved. I didn't look into it too far yet

### System metadata

system: "x86_64-linux", multi-user?: no, version: nix-env (Nix) 2.33.0, nixpkgs: not found

### Notify maintainers

@bjornfor 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/475231
