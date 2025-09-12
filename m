From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: searxng
Date: Fri, 12 Sep 2025 03:41:12 +0000
Message-ID: <442264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442264
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

- Try to build searxng.
- Observe the build fails

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/307005576

### Relevant log output

```console
(... truncated)
2025-09-12 03:01:35,379 INFO:wheel: adding 'searxng-2025.8.29+b8085d2>
2025-09-12 03:01:35,380 INFO:root: removing build/bdist.linux-x86_64/>
Successfully built searxng-2025.8.29+b8085d27-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/searxng-2025.8.29+b8085d27...OK
Repacking wheel as ./searxng-2025.8.29+b8085d27-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for searxng-2025.8.29+b8085d27-py3-none>
  - typer-slim==0.16.1 not satisfied by version 0.16.0
```

### Additional context

I did this when trying to update a server. I am not currently running this version of nixpkgs, so `nix-info` will not be accurate. The latest commit as of the time of this issue being posted is: ab0f3607a6c7486ea22229b92ed2d355f1482ee0

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.5-zen1, NixOS, 25.11 (Xantusia), 25.11.20250908.b599843`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/5izw1shpjxb9qhlf67bx427cih5czj8w-source`

### Notify maintainers


@SuperSandro2000 @999eagle 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/442264
