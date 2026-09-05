From: "cdombroski" <cdombroski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: starfox64recomp
Date: Sat, 05 Sep 2026 21:20:17 +0000
Message-ID: <560329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560329
X-GitHub-Login: cdombroski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

- Import the appropriate rom into the nix store 
- Attempt to build the package

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/8f4zzj59szrzmb8clsna2hzlwk1b57ns-source.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/ip25xbxrs0if50p840jznpfp4pph7sk9-source
       Last 10 log lines:
       > structuredAttrs is enabled
       > exporting https://github.com/sonicdcer/Starfox64Recomp.git (rev refs/tags/1.0.3) into /nix/store/ip25xbxrs0if50p840jznpfp4pph7sk9-source
       > Initialized empty Git repository in /nix/store/ip25xbxrs0if50p840jznpfp4pph7sk9-source/.git/
       > fatal: could not read Username for 'https://github.com': No such device or address
       > fatal: could not read Username for 'https://github.com': No such device or address
       > fatal: could not read Username for 'https://github.com': No such device or address
       > ERROR: `git fetch' failed.
       > This might be due to the dumb transfer protocol not supporting shallow fetch or no-tag cloning. Trying with `--tags' and without `--depth=1'...
       > fatal: could not read Username for 'https://github.com': No such device or address
       > Unable to checkout refs/tags/1.0.3 from https://github.com/sonicdcer/Starfox64Recomp.git.
       For full logs, run:
         nix log /nix/store/8f4zzj59szrzmb8clsna2hzlwk1b57ns-source.drv
error: Cannot build '/nix/store/bk64mrlbdf9d3zydai2yybwjig5nn5w0-starfox64recomp-1.0.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/pchwlk6ryjhz447fqknda3kv530pwmxi-starfox64recomp-1.0.3
```

### Additional context

Repository appears to have moved to gitlab: https://gitlab.com/sonicdcer/Starfox64Recomp

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.47, NixOS, 26.05 (Yarara), 26.05.20260827.d57af92`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `""`
 - nixpkgs: `/nix/store/p2zzpis4b9gr029pffclrgc4b696h4rc-source`

### Notify maintainers

@qubitnano 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/560329
