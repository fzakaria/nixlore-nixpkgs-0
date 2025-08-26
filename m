From: "carschandler" <carschandler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: aws-sam-cli
Date: Tue, 26 Aug 2025 12:22:06 +0000
Message-ID: <437103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437103
X-GitHub-Login: carschandler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix shell nixpkgs/nixos-unstable#aws-sam-cli

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/305732116

### Relevant log output

```console
error: builder for '/nix/store/p2ch0vgs8nq02mlzps3kpwh3pw12xj9y-aws-sam-cli-1.135.0.drv' failed with exit code 1;
       last 25 log lines:
       > adding 'samcli/local/services/base_local_service.py'
       > adding 'samcli/settings/__init__.py'
       > adding 'samcli/vendor/__init__.py'
       > adding 'samcli/vendor/serverlessrepo/__init__.py'
       > adding 'samcli/vendor/serverlessrepo/application_metadata.py'
       > adding 'samcli/vendor/serverlessrepo/exceptions.py'
       > adding 'samcli/vendor/serverlessrepo/parser.py'
       > adding 'samcli/vendor/serverlessrepo/publish.py'
       > adding 'aws_sam_cli-1.135.0.dist-info/METADATA'
       > adding 'aws_sam_cli-1.135.0.dist-info/WHEEL'
       > adding 'aws_sam_cli-1.135.0.dist-info/entry_points.txt'
       > adding 'aws_sam_cli-1.135.0.dist-info/top_level.txt'
       > adding 'aws_sam_cli-1.135.0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built aws_sam_cli-1.135.0-py3-none-any.whl
       > Finished creating a wheel...
       > /build/source/dist /build/source
       > Unpacking to: unpacked/aws_sam_cli-1.135.0...OK
       > Repacking wheel as ./aws_sam_cli-1.135.0-py3-none-any.whl...OK
       > /build/source
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for aws_sam_cli-1.135.0-py3-none-any.whl
       >   - aws-lambda-builders==1.53.0 not satisfied by version 1.56.0
       For full logs, run:
         nix log /nix/store/p2ch0vgs8nq02mlzps3kpwh3pw12xj9y-aws-sam-cli-1.135.0.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.40, NixOS, 25.11 (Xantusia), 25.11.20250825.3b9f00d`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/4danq4f7rxpsax7bx18709c533v9krii-source`

### Notify maintainers

@lo1tuma @anthonyroussel 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/437103
