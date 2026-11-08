From: "rodrada" <rodrada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: localsend: fails to launch on x86_64-linux
Date: Sun, 08 Nov 2026 19:37:59 +0000
Message-ID: <585072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585072
X-GitHub-Login: rodrada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When trying to launch LocalSend in the terminal, the following error appears:

```
dani@envy15 ~> localsend_app
/home/dani/.local/state/nix/profile/bin/localsend_app: error while loading shared libraries: libz.so.1: cannot open shared object file: No such file or directory
```


### Steps to reproduce

Install LocalSend and try to launch it from the shell.

### Expected behaviour

It launches correctly, without any error.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.62, NixOS, 26.11 (Zokor), 26.11.20261107.f4a03c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/02h6ym8j8qvxpjps56n9gx4gxqpg26a0-source`

### Notify maintainers

@sikmir @linsui @Pandapip1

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
GitHub: https://github.com/NixOS/nixpkgs/issues/585072
