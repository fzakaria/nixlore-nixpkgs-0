From: "kha20240826" <kha20240826@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: aws-sam-cli
Date: Fri, 19 Dec 2025 09:47:13 +0000
Message-ID: <472333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472333
X-GitHub-Login: kha20240826
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

Got an error when using nix in github action to recover aws-sam-cli from 25.11 channel

https://github.com/kha20240826/nix-gaction-awscli/actions/runs/20366177344/job/58521672692

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/4mb5p9a86nnjxrsqg0dvxz82winrlik5-aws-sam-cli-1.143.0.drv' failed with exit code 1;
       last 25 log lines:
       > adding 'samcli/settings/__init__.py'
       > adding 'samcli/vendor/__init__.py'
       > adding 'samcli/vendor/serverlessrepo/__init__.py'
       > adding 'samcli/vendor/serverlessrepo/application_metadata.py'
       > adding 'samcli/vendor/serverlessrepo/exceptions.py'
       > adding 'samcli/vendor/serverlessrepo/parser.py'
       > adding 'samcli/vendor/serverlessrepo/publish.py'
       > adding 'aws_sam_cli-1.143.0.dist-info/METADATA'
       > adding 'aws_sam_cli-1.143.0.dist-info/WHEEL'
       > adding 'aws_sam_cli-1.143.0.dist-info/entry_points.txt'
       > adding 'aws_sam_cli-1.143.0.dist-info/top_level.txt'
       > adding 'aws_sam_cli-1.143.0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built aws_sam_cli-1.143.0-py3-none-any.whl
       > Finished creating a wheel...
       > /home/runner/_work/_temp/nix-build-aws-sam-cli-1.143.0.drv-0/source/dist /home/runner/_work/_temp/nix-build-aws-sam-cli-1.143.0.drv-0/source
       > Unpacking to: unpacked/aws_sam_cli-1.143.0...OK
       > Repacking wheel as ./aws_sam_cli-1.143.0-py3-none-any.whl...OK
       > /home/runner/_work/_temp/nix-build-aws-sam-cli-1.143.0.drv-0/source
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for aws_sam_cli-1.143.0-py3-none-any.whl
       >   - click==8.1.8 not satisfied by version 8.2.1
       >   - aws-lambda-builders==1.57.0 not satisfied by version 1.58.0
       For full logs, run 'nix log /nix/store/4mb5p9a86nnjxrsqg0dvxz82winrlik5-aws-sam-cli-1.143.0.drv'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.0-1018-azure, Ubuntu, 24.04.3 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.1`
 - nixpkgs: `/nix/store/sv9jlcvv5xc84inlscgmxpcd5584cz0c-source`

### Notify maintainers


@lo1tuma  @anthonyroussel 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/472333
