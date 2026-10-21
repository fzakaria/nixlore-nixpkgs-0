From: "Anseryde" <Anseryde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.14-deal-4.24.6
Date: Wed, 21 Oct 2026 16:20:55 +0000
Message-ID: <576908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576908
X-GitHub-Login: Anseryde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Try to build it

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/350271781

### Relevant log output

```console
error: Cannot build '/nix/store/8dm356dycvalz8l2ki56i10mk2bh16gj-python3.14-deal-4.24.6.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/3z89z9gc6awz0xkdh3vzq0lafji1ihci-python3.14-deal-4.24.6
         /nix/store/bgh3q5n1gwb2k4fr59dvxi3msl5ni450-python3.14-deal-4.24.6-dist
       Last 25 log lines:
       >     @eval_stmt.register(astroid.Import)
       >
       > ../../nix/store/zy9rv46wkiqg485qn36nr4ib2s0zh0dh-python3.14-deal-solver-0.1.2/lib/python3.14/site-packages/deal_solver/_eval_stmt.py:188
       >   /nix/store/zy9rv46wkiqg485qn36nr4ib2s0zh0dh-python3.14-deal-solver-0.1.2/lib/python3.14/site-packages/deal_solver/_eval_stmt.py:188: DeprecationWarning: importing 'Pass' from 'astroid' is deprecated and will be removed in v5, import it from 'astroid.nodes' instead
       >     @eval_stmt.register(astroid.Pass)
       >
       > ../../nix/store/1p2fja7y7dy76d7jbkrc51wrlssdz6zf-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124
       >   /nix/store/1p2fja7y7dy76d7jbkrc51wrlssdz6zf-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124: PytestRemovedIn10Warning: Passing a non-Collection iterable to parametrize is deprecated.
       >   Test: tests/test_doctest.py::test_doctest, argvalues type: chain
       >   Please convert to a list or tuple.
       >   See https://docs.pytest.org/en/stable/deprecations.html#parametrize-iterators
       >     metafunc.parametrize(*marker.args, **marker.kwargs, _param_mark=marker)
       >
       > ../../nix/store/1p2fja7y7dy76d7jbkrc51wrlssdz6zf-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124
       >   /nix/store/1p2fja7y7dy76d7jbkrc51wrlssdz6zf-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124: PytestRemovedIn10Warning: Passing a non-Collection iterable to parametrize is deprecated.
       >   Test: tests/test_linter/test_extractors/test_exceptions.py::test_compare_with_docstring_parser, argvalues type: generator
       >   Please convert to a list or tuple.
       >   See https://docs.pytest.org/en/stable/deprecations.html#parametrize-iterators
       >     metafunc.parametrize(*marker.args, **marker.kwargs, _param_mark=marker)
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > ERROR tests/test_linter/test_extractors/test_exceptions.py - FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/gzq956bbbyrh0kz97ffnd8g5zga5704y-python3.14-docstring-parser-0.18.0/lib/python3.14/site-packages/docstring_parser/tests'
       > !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
       > ================= 38 deselected, 47 warnings, 1 error in 8.36s =================
       For full logs, run:
         nix log /nix/store/8dm356dycvalz8l2ki56i10mk2bh16gj-python3.14-deal-4.24.6.drv
error: Cannot build '/nix/store/n2nblfracx8sf3a9dlrwr3qzssf817nv-gearlever-3.4.7-fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2lqqyshvmymgcp136971qlqb5ccsjx0d-gearlever-3.4.7-fish-completions
error: Cannot build '/nix/store/a05krjblh42jy61ji9bh39lgzsy6xds6-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jnhhia8ka6rwcihxhbap47n537rgl9hc-home-manager-path
error: Cannot build '/nix/store/k5f8dfr24w8895izyz2j748nhza81xl6-man-paths.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ldkmj3fbr87j38aymlc06pli4cq773xp-man-paths
error: Cannot build '/nix/store/bh4n4965zjx5agqwpsbs8mqizslcl0ri-python3.14-icontract-2.7.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6lwkgnnrimcif3c45jhwxh3hww4sk0r6-python3.14-icontract-2.7.3
         /nix/store/wxb3fxc41wjbpag8337c5pl0l669riq7-python3.14-icontract-2.7.3-dist
error: Cannot build '/nix/store/d343dfc9nfsi46jikdbqdnmlszpazv2s-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/c9r7a2z068hsb8rw9ix5vbdbdbgx7aqw-home-manager-generation
error: Cannot build '/nix/store/2mif83xb2dk29b7a8d1n6l1c18apfjdd-python3.14-pylddwrap-1.2.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hn18vd190rm5hfcyxl6q511093zq7n16-python3.14-pylddwrap-1.2.2
         /nix/store/wvmwp8vbqdfzm74dib5vsba3wf7phx8c-python3.14-pylddwrap-1.2.2-dist
error: Cannot build '/nix/store/dvrav5d3dprzlws6j9fj3lxslcsbyphn-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/vzrqrn9s4mb0m9kw4kbjlywc0pw1c4vw-user-environment
error: Cannot build '/nix/store/54pcfy9m4qf973z7qdv095nbrjx1chy5-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ybdj9znva54k7l8yyi18x59lm6czcrmm-etc
error: Cannot build '/nix/store/3h3dxm4n4bd2q90cxra38d2ldgh3im2y-nix-alien-0.1.0+git_07c41bf.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8by5j95r4a7vrqddpv01bgw52pyk7dwy-nix-alien-0.1.0+git_07c41bf
         /nix/store/vcviw94ncnxhdcmlm3bf1g7qxs7cxn1z-nix-alien-0.1.0+git_07c41bf-dist
error: Cannot build '/nix/store/r5fp29j7qqxrybrg5z3glnbqg5sg2qzz-nixos-system-Fisapura-26.11.20261020.02c087f.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/99xppqq0v5k0clybjh9p0fqy6rwr8dcz-nixos-system-Fisapura-26.11.20261020.02c087f
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/emma/nix_configs#nixosConfigurations."fisapura".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.8, NixOS, 26.11 (Zokor), 26.11.20261001.c59305b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/fd5qgysvbfx27wj651swlr899w6jnbwd-source`

### Notify maintainers

@gador 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/576908
