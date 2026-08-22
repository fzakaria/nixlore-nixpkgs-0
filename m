From: "ByeW0r1d" <ByeW0r1d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flacon 12.0.0 does not include sox utility
Date: Sat, 22 Aug 2026 22:11:39 +0000
Message-ID: <555522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555522
X-GitHub-Login: ByeW0r1d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

After last upgrade flacon to 12.0.0 i have noticed, that i can not split audiofiles anymore. Flacon informs me, that sox utility is not installed.

### Steps to reproduce

Steps to reproduce the behavior:

 1.  Open audio file that have cue sheet in flacon;
  2.  Convert button is non active and flacon informs me about error.


### Expected behaviour

flacon should have sox utility to split audio files.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.0, NixOS, 26.05 (Yarara), 26.05.8045.b18a4b905f8d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05, nixos-unstable"`
 - nixpkgs: `/nix/store/1pprdf67sa5mzzxx7w792m3kdf255141-nixos-26.05/nixos`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/555522
