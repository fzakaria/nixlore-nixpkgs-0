From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: home-assistant-custom-lovelace-modules.advanced-camera-card: hash mismatch
Date: Wed, 10 Jun 2026 03:45:57 +0000
Message-ID: <530207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530207
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

It specifies `leaveDotGit = true` which I assume makes the source non-reproducible.

### Steps to reproduce

```
$ nix-build -A home-assistant-custom-lovelace-modules.advanced-camera-card.src --check
checking outputs of '/nix/store/nkfb33prgyira7i05ylgxar93ryld510-source.drv'...
structuredAttrs is enabled
exporting https://github.com/dermotduffy/advanced-camera-card.git (rev refs/tags/v7.27.4) into /nix/store/y44g0n4pyg1wrx7600wn9kmzldr0xdpl-source
Initialized empty Git repository in /nix/store/y44g0n4pyg1wrx7600wn9kmzldr0xdpl-source/.git/
remote: Enumerating objects: 1119, done.
remote: Counting objects: 100% (1119/1119), done.
remote: Compressing objects: 100% (1010/1010), done.
remote: Total 1119 (delta 81), reused 872 (delta 73), pack-reused 0 (from 0)
Receiving objects: 100% (1119/1119), 100.99 MiB | 17.41 MiB/s, done.
Resolving deltas: 100% (81/81), done.
From https://github.com/dermotduffy/advanced-camera-card
 * tag               v7.27.4    -> FETCH_HEAD
Switched to a new branch 'fetchgit'
Enumerating objects: 1119, done.
Counting objects: 100% (1119/1119), done.
Compressing objects: 100% (1083/1083), done.
Writing objects: 100% (1119/1119), done.
Total 1119 (delta 88), reused 1031 (delta 0), pack-reused 0 (from 0)
Enumerating objects: 1119, done.
Nothing new to pack.
error: hash mismatch in fixed-output derivation '/nix/store/nkfb33prgyira7i05ylgxar93ryld510-source.drv':
           likely URL: (unknown)
            specified: sha256-GHSyDdKGgPPMbcPIqlQbRA0V8gPd1YsId8gqPF0VgTs=
                  got: sha256-jI5aEcLGNw8UTdwgwAlbowuqF1DvniW1GR750EYeDec=
        expected path: /nix/store/y44g0n4pyg1wrx7600wn9kmzldr0xdpl-source
             got path: /nix/store/4x7pqihc1ljvpcwi62ka0gjpgzcch661-source
```

### Expected behaviour

No hash mismatch.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.92, NixOS, 26.11 (Zokor), 26.11.20260602.9ad99de`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2

### Notify maintainers

@mweinelt 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/530207
