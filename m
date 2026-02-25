From: "UnlimitedCookies" <UnlimitedCookies@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mitmproxy
Date: Wed, 25 Feb 2026 00:43:46 +0000
Message-ID: <493860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493860
X-GitHub-Login: UnlimitedCookies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

- build `mitmproxy`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322357198

### Relevant log output
```console
Successfully built mitmproxy-12.2.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/mitmproxy-12.2.1...OK
Repacking wheel as ./mitmproxy-12.2.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mitmproxy-12.2.1-py3-none-any.whl
  - aioquic<=1.2.0,>=1.2.0 not satisfied by version 1.3.0
  - asgiref<=3.10.0,>=3.2.10 not satisfied by version 3.11.0
  - pyparsing<=3.2.5,>=2.4.2 not satisfied by version 3.3.2
  - ruamel-yaml<=0.18.16,>=0.18.10 not satisfied by version 0.19.1
  - tornado<=6.5.2,>=6.5.0 not satisfied by version 6.5.4
  - wsproto<=1.2.0,>=1.0 not satisfied by version 1.3.2
```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251221.a653104`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/1ny7brxnqbx6xilj7mjdlinzpb5a1s3i-source`

### Notify maintainers

@SuperSandro2000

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
GitHub: https://github.com/NixOS/nixpkgs/issues/493860
