From: "MaddyGuthridge" <MaddyGuthridge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gaphor
Date: Thu, 26 Feb 2026 12:24:30 +0000
Message-ID: <494352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494352
X-GitHub-Login: MaddyGuthridge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Attempt to update Gaphor to 3.2.0.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322112345

### Relevant log output

```console
gaphor> =========================== short test summary info ============================
gaphor> FAILED gaphor/storage/tests/test_mergeconflict.py::test_split_git_repo - AttributeError: module 'dulwich.porcelain' has no attribute 'checkout_branch'
gaphor> === 1 failed, 1716 passed, 148 deselected, 1 xfailed, 12 warnings in 36.74s ====
error: Cannot build '/nix/store/0pqp4vpkfy003wig3avpd44yckm37k6i-gaphor-3.2.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/awh05q38hwp13w3w00czhbsl2x92q9m9-gaphor-3.2.0-dist
         /nix/store/x3rqh98kkjr1vgqqfwckxbk40j588gsg-gaphor-3.2.0
       Last 25 log lines:
       >
       > gaphor/plugins/autolayout/tests/test_pydot.py::test_layout_diagram
       >   /nix/store/9ww0h5ig9319dn40i378dnznpfsdg81c-python3.13-pydot-4.0.1/lib/python3.13/site-packages/pydot/dot_parser.py:376: PyparsingDeprecationWarning: 'setParseAction' deprecated - use 'set_parse_action'
       >     node_stmt.setParseAction(push_node_stmt)
       >
       > gaphor/plugins/autolayout/tests/test_pydot.py::test_layout_diagram
       >   /nix/store/9ww0h5ig9319dn40i378dnznpfsdg81c-python3.13-pydot-4.0.1/lib/python3.13/site-packages/pydot/dot_parser.py:377: PyparsingDeprecationWarning: 'setParseAction' deprecated - use 'set_parse_action'
       >     default_stmt.setParseAction(push_default_stmt)
       >
       > gaphor/plugins/autolayout/tests/test_pydot.py::test_layout_diagram
       >   /nix/store/9ww0h5ig9319dn40i378dnznpfsdg81c-python3.13-pydot-4.0.1/lib/python3.13/site-packages/pydot/dot_parser.py:379: PyparsingDeprecationWarning: 'setParseAction' deprecated - use 'set_parse_action'
       >     subgraph.setParseAction(push_subgraph_stmt)
       >
       > gaphor/plugins/autolayout/tests/test_pydot.py::test_layout_diagram
       >   /nix/store/9ww0h5ig9319dn40i378dnznpfsdg81c-python3.13-pydot-4.0.1/lib/python3.13/site-packages/pydot/dot_parser.py:380: PyparsingDeprecationWarning: 'setParseAction' deprecated - use 'set_parse_action'
       >     graph_stmt.setParseAction(push_graph_stmt)
       >
       > gaphor/plugins/autolayout/tests/test_pydot.py::test_layout_diagram
       >   /nix/store/9ww0h5ig9319dn40i378dnznpfsdg81c-python3.13-pydot-4.0.1/lib/python3.13/site-packages/pydot/dot_parser.py:381: PyparsingDeprecationWarning: 'setParseAction' deprecated - use 'set_parse_action'
       >     parser.setParseAction(push_top_graph_stmt)
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED gaphor/storage/tests/test_mergeconflict.py::test_split_git_repo - AttributeError: module 'dulwich.porcelain' has no attribute 'checkout_branch'
       > === 1 failed, 1716 passed, 148 deselected, 1 xfailed, 12 warnings in 36.74s ====
       For full logs, run:
         nix log /nix/store/0pqp4vpkfy003wig3avpd44yckm37k6i-gaphor-3.2.0.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.13, NixOS, 25.11 (Xantusia), 25.11.6327.c217913993d6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/hknnhckf6b70w5h6mb7nxqjshszl5gg6-nixos-25.11/nixos`

### Notify maintainers

@normalcea @Aleksanaa @getchoo @michaelgrahamevans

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
GitHub: https://github.com/NixOS/nixpkgs/issues/494352
