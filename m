From: "Alexuty07" <Alexuty07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.textstat
Date: Thu, 26 Feb 2026 19:51:36 +0000
Message-ID: <494468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494468
X-GitHub-Login: Alexuty07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix build "github:NixOS/nixpkgs/nixos-unstable-small#python313Packages.textstat"`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322193043

### Relevant log output

```console
error: Cannot build '/nix/store/cf2yh53rv7ddklc8ia8gr29j2569d41n-python3.13-textstat-0.7.12.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/mky314wxlhlccsmnlz085hwgvpxdfpr0-python3.13-textstat-0.7.12-dist
         /nix/store/wah505q35h9vhyi9g3sh63mqjdd0fbla-python3.13-textstat-0.7.12
       Last 25 log lines:
       > adding 'textstat/backend/utils/_get_cmudict.py'
       > adding 'textstat/backend/utils/_get_grade_suffix.py'
       > adding 'textstat/backend/utils/_get_lang_cfg.py'
       > adding 'textstat/backend/utils/_get_lang_easy_words.py'
       > adding 'textstat/backend/utils/_get_lang_root.py'
       > adding 'textstat/backend/utils/_get_pyphen.py'
       > adding 'textstat/backend/utils/_typed_cache.py'
       > adding 'textstat/backend/utils/constants.py'
       > adding 'textstat/backend/validations/__init__.py'
       > adding 'textstat/backend/validations/_is_difficult_word.py'
       > adding 'textstat/resources/en/easy_words.txt'
       > adding 'textstat/resources/es/easy_words.txt'
       > adding 'textstat-0.7.11.dist-info/licenses/LICENSE'
       > adding 'textstat-0.7.11.dist-info/METADATA'
       > adding 'textstat-0.7.11.dist-info/WHEEL'
       > adding 'textstat-0.7.11.dist-info/top_level.txt'
       > adding 'textstat-0.7.11.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built textstat-0.7.11-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for textstat-0.7.11-py3-none-any.whl
       >   - nltk not installed
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.12, NixOS, 26.05 (Yarara), 26.05.20260219.724cf38`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/6rf77xqnx3kcak862lnngzkk2x63d95k-nixpkgs/nixpkgs`

### Notify maintainers

@Aleksanaa 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/494468
