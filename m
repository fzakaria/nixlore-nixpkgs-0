From: "grayson-inspry" <grayson-inspry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mycli
Date: Thu, 10 Dec 2026 18:06:03 +0000
Message-ID: <600446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600446
X-GitHub-Login: grayson-inspry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Steps to reproduce

nix build 'github:nixos/nixpkgs?rev=26.11#mycli'

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/356913630

### Relevant log output

```console
error: Cannot build '/nix/store/pl6c4xmy8l17av6bnrjxwabzqxvxabz1-mycli-2.20.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/383z5sv1qnl4b8p2hxvnwkjph51vdbzb-mycli-2.20.0-dist
         /nix/store/ndjjzfm6nh3a1s757856ml3z42z36fnq-mycli-2.20.0
       Last 25 log lines:
       > adding 'mycli/packages/special/utils.py'
       > adding 'mycli/packages/tabular_output/__init__.py'
       > adding 'mycli/packages/tabular_output/sql_format.py'
       > adding 'mycli/resources/completions/bash/mycli'
       > adding 'mycli/resources/completions/fish/mycli.fish'
       > adding 'mycli/resources/completions/zsh/_mycli'
       > adding 'mycli-2.20.0.dist-info/licenses/AUTHORS.rst'
       > adding 'mycli-2.20.0.dist-info/licenses/LICENSE.txt'
       > adding 'mycli-2.20.0.dist-info/METADATA'
       > adding 'mycli-2.20.0.dist-info/WHEEL'
       > adding 'mycli-2.20.0.dist-info/entry_points.txt'
       > adding 'mycli-2.20.0.dist-info/top_level.txt'
       > adding 'mycli-2.20.0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built mycli-2.20.0-py3-none-any.whl
       > Finished creating a wheel...
       > /build/source/dist /build/source
       > Unpacking to: unpacked/mycli-2.20.0...OK
       > Repacking wheel as ./mycli-2.20.0-py3-none-any.whl...OK
       > /build/source
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for mycli-2.20.0-py3-none-any.whl
       >   - pycryptodomex~=3.23.0 not satisfied by version 3.24.1
       For full logs, run:
         nix log /nix/store/pl6c4xmy8l17av6bnrjxwabzqxvxabz1-mycli-2.20.0.drv
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.66, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"home-manager-25.11.tar.gz, nixos-25.11"`
 - nixpkgs: `/nix/store/1dmnilpl6grwwi8yq449npcpylqpf0jr-source`

### Notify maintainers

@jojosch 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/600446
