From: "JMarianoIFSTTAR" <JMarianoIFSTTAR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Newelle : ModuleNotFoundError: No module named 'model2vec'
Date: Tue, 26 May 2026 08:58:38 +0000
Message-ID: <524367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524367
X-GitHub-Login: JMarianoIFSTTAR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

While using Newelle, a log in the terminal shows that model2vec is nt found...

### Steps to reproduce

Juste calling newelle (1.3.7) /  Ubuntu 24.04 / nix-env (Nix) 2.35pre20260407_a37db9d2

### Expected behaviour

Newelle running without this warning...

### Screenshots

_No response_

### Relevant log output

```console
newelle 

(newelle:385288): Adwaita-WARNING **: 10:50:05.893: Given child of type 'AdwPreferencesGroup' not found in AdwViewStack
Exception in thread Thread-25 (load_handlers):
Traceback (most recent call last):
  File "/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/threading.py", line 1044, in _bootstrap_inner
    self.run()
    ~~~~~~~~^^
  File "/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/threading.py", line 995, in run
    self._target(*self._args, **self._kwargs)
    ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/9ccr8r8iynd9qdaqd0lb4m82dhllnkh7-newelle-1.3.7/share/newelle/newelle/controller.py", line 2112, in load_handlers
    self.embedding.load_model()
    ~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/9ccr8r8iynd9qdaqd0lb4m82dhllnkh7-newelle-1.3.7/share/newelle/newelle/handlers/embeddings/model2vec.py", line 33, in load_model
    from model2vec import StaticModel
ModuleNotFoundError: No module named 'model2vec'
```

### Additional context

``

### System metadata

`- system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-1020-oem, Ubuntu, 24.04.4 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35pre20260407_a37db9d2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/mi1ks9yjj22pz4zirwy152lsdsmlmprh-nixpkgs/nixpkgs`

`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/524367
