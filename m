From: "mateoalfaro" <mateoalfaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jetbrains Clion: error while loading shared libraries: libstdc++.so.6
Date: Tue, 28 Jul 2026 21:57:47 +0000
Message-ID: <546843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546843
X-GitHub-Login: mateoalfaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

After the latest update on the unstable version i have been unable to compile any code in Clion as there is an error message on boot "You can continue to work, but the full functionality will be available after restart.
Please contact CLion support and attach the zipped log folder.

Possible reasons:
• error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory"

https://github.com/user-attachments/assets/c8205712-b14e-45ec-b3c9-dc1f11d544e6

### Steps to reproduce

Just open Clion

### Expected behaviour

no critical failure

### Screenshots

_No response_

### Relevant log output
```console
the show log on files button leads to an empty folder
```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 7.1.5, NixOS, 26.11 (Zokor), 26.11.20260726.624af66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/aiapnjc6w07cz0jxy8s3j8cg1vfh1k8b-source`

### Notify maintainers

@theCapypara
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
GitHub: https://github.com/NixOS/nixpkgs/issues/546843
