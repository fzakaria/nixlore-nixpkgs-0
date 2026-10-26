From: "ava5627" <ava5627@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Packages.qtile-extras
Date: Mon, 26 Oct 2026 22:53:08 +0000
Message-ID: <579425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579425
X-GitHub-Login: ava5627
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

```sh
nix build 'github:NixOS/nixpkgs/3ec636362e1816bc2f0888fa0fa2c69f1bc9e504#python314Packages.qtile-extras'
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/350463201

### Relevant log output

```console
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=test/widget/test_iwd.py --ignore-glob=test/widget/test_upower.py --ignore-glob=test/widget/test_strava.py -k not\ \(test_brightness_power_saving\)\ and\ not\ \(test_global_menu\)\ and\ not\ \(test_mpri>
============================= test session starts ==============================
platform linux -- Python 3.14.8, pytest-9.1.1, pluggy-1.6.0 -- /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14
cachedir: .pytest_cache
rootdir: /build/source
configfile: setup.cfg
plugins: anyio-4.15.1, asyncio-1.4.0, lazy-fixture-0.6.3, rerunfailures-16.6, xdist-3.8.0
asyncio: mode=Mode.STRICT, debug=False, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
^Mcreated: 16/16 workers^Minitialized: 1/16 workers^Minitialized: 2/16 workers^Minitialized: 3/16 workers^Minitialized: 4/16 workers^Minitialized: 5/16 workers^Minitialized: 6/16 workers^Minitialized: 7/16 workers^Minitialized: 8/16 worker>
^Minitialized: 14/16 workersDefault terminal has not been found.
^Minitialized: 15/16 workersDefault terminal has not been found.
Default terminal has not been found.
^Minitialized: 16/16 workers^Mready: 1/16 workers       ^Mcollecting: 0/16 workers^Mcollecting: 0/16 workers^Mcollecting: 0/16 workers^Mcollecting: 0/16 workers^Mcollecting: 0/16 workers^Mcollecting: 0/16 workers^Mcollecting: 0/16 workers^>
^Mcollecting: 0/16 workers^Mcollecting: 0/16 workers^Mcollecting: 0/16 workers^Mcollecting: 0/16 workersDefault terminal has not been found.
Default terminal has not been found.
Default terminal has not been found.
^Mcollecting: 0/16 workers^Mcollecting: 0/16 workers^Mcollecting: 0/16 workers^Mcollecting: 0/16 workers^Mcollecting: 0/16 workers^Mcollecting: 0/16 workersDefault terminal has not been found.
Default terminal has not been found.
Default terminal has not been found.
^Mcollecting: 0/16 workers^Mcollecting: 0/16 workersDefault terminal has not been found.
^Mcollecting: 0/16 workers^Mcollecting: 0/16 workersDefault terminal has not been found.
^Mcollecting: 0/16 workers^Mcollecting: 0/16 workers^Mcollecting: 0/16 workers^Mcollecting: 0/16 workersDefault terminal has not been found.
Default terminal has not been found.
^Mcollecting: 0/16 workers^M16 workers [0 items]    
scheduling tests via LoadScheduling
Default terminal has not been found.

============================ no tests ran in 2.34s =============================
Default terminal has not been found.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.53, NixOS, 26.11 (Zokor), 26.11.20260923.4975466`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/398fqjqkp383m7pyla9nxpi1is5vzywh-source`

### Notify maintainers

@arjan-s 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/579425
