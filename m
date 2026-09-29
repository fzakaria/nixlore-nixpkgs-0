From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wifi-qr: Fails to do anything
Date: Tue, 29 Sep 2026 06:02:36 +0000
Message-ID: <568121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568121
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

The `wifi-qr` tool dies with:

```
ERROR: zbar processor in zbar_processor_init():
    system error: spawning input thread
```

for me and I am not sure whether this is a packaging issue or a downstream issue.
I am currently on a very slow wifi (😆, that's why I am trying to get the password to another one...), so it makes no sense for me to check whether the package just needs an upgrade and build it myself, so I am here to report it.

### Steps to reproduce

```
wifi-qr -s
```

### Expected behaviour

It does its job and does not crash.

### Screenshots

_No response_

### Relevant log output

```console
ERROR: zbar processor in zbar_processor_init():
    system error: spawning input thread
```

### Additional context

_No response_

### System metadata

My wifi is too slow to execute the command needed here.

I am on stable nixos with multi-user installation. Not sure whether that matters at all for the package.

### Notify maintainers

@ambroisie 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/568121
