From: "mnixry" <mnixry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pdm
Date: Fri, 24 Apr 2026 04:27:50 +0000
Message-ID: <512985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512985
X-GitHub-Login: mnixry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce
```
nix shell "github:NixOS/nixpkgs/nixos-unstable-small#pdm"
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/327065600

### Relevant log output
```console
2026-04-23T17:15:58.9188105Z error: Cannot build '/nix/store/gqcls1h3wmy250r3dv0h90wi5h58c2as-pdm-2.26.6.drv'.
2026-04-23T17:15:58.9189266Z        Reason: builder failed with exit code 1.
2026-04-23T17:15:58.9189991Z        Output paths:
2026-04-23T17:15:58.9190782Z          /nix/store/6mwks1fnkwcpyfmlaij3pagb4qjbhjyh-pdm-2.26.6-dist
2026-04-23T17:15:58.9191857Z          /nix/store/vy0xk7xwvbsx3316vk865hfxjgk7h6pi-pdm-2.26.6
2026-04-23T17:15:58.9192652Z        Last 25 log lines:
2026-04-23T17:15:58.9193299Z        >  - Adding src/pdm/py.typed -> pdm/py.typed
2026-04-23T17:15:58.9194187Z        >  - Adding src/pdm/pytest.py -> pdm/pytest.py
2026-04-23T17:15:58.9195118Z        >  - Adding src/pdm/resolver/__init__.py -> pdm/resolver/__init__.py
2026-04-23T17:15:58.9196588Z        >  - Adding src/pdm/resolver/base.py -> pdm/resolver/base.py
2026-04-23T17:15:58.9197603Z        >  - Adding src/pdm/resolver/graph.py -> pdm/resolver/graph.py
2026-04-23T17:15:58.9199388Z        >  - Adding src/pdm/resolver/providers.py -> pdm/resolver/providers.py
2026-04-23T17:15:58.9200586Z        >  - Adding src/pdm/resolver/python.py -> pdm/resolver/python.py
2026-04-23T17:15:58.9201669Z        >  - Adding src/pdm/resolver/reporters.py -> pdm/resolver/reporters.py
2026-04-23T17:15:58.9202823Z        >  - Adding src/pdm/resolver/resolvelib.py -> pdm/resolver/resolvelib.py
2026-04-23T17:15:58.9204406Z        >  - Adding src/pdm/resolver/uv.py -> pdm/resolver/uv.py
2026-04-23T17:15:58.9207980Z        >  - Adding src/pdm/signals.py -> pdm/signals.py
2026-04-23T17:15:58.9209820Z        >  - Adding src/pdm/termui.py -> pdm/termui.py
2026-04-23T17:15:58.9210631Z        >  - Adding src/pdm/utils.py -> pdm/utils.py
2026-04-23T17:15:58.9211562Z        >  - Adding pdm-2.26.6.dist-info/RECORD -> pdm-2.26.6.dist-info/RECORD
2026-04-23T17:15:58.9212528Z        > Successfully built pdm-2.26.6-py3-none-any.whl
2026-04-23T17:15:58.9213412Z        > Finished creating a wheel...
2026-04-23T17:15:58.9214113Z        > /build/source/dist /build/source
2026-04-23T17:15:58.9215216Z        > Unpacking to: unpacked/pdm-2.26.6...OK
2026-04-23T17:15:58.9216494Z        > Repacking wheel as ./pdm-2.26.6-py3-none-any.whl...OK
2026-04-23T17:15:58.9217515Z        > /build/source
2026-04-23T17:15:58.9218175Z        > Finished executing pypaBuildPhase
2026-04-23T17:15:58.9218963Z        > Running phase: pythonRuntimeDepsCheckHook
2026-04-23T17:15:58.9219739Z        > Executing pythonRuntimeDepsCheck
2026-04-23T17:15:58.9226490Z        > Checking runtime dependencies for pdm-2.26.6-py3-none-any.whl
2026-04-23T17:15:58.9227757Z        >   - installer<0.8,>=0.7 not satisfied by version 1.0.0
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.12-xanmod1, NixOS, 26.05 (Yarara), 26.05.20260412.c88e63f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `/nix/store/9d05ri1s3j29d9abh53fvi8kbqjg80as-source`

### Notify maintainers

@cpcloud @natsukium @misilelab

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
GitHub: https://github.com/NixOS/nixpkgs/issues/512985
