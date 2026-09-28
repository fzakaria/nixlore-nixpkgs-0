From: "ninousf" <ninousf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calamares-nixos-extension: old date in bios results in 'the system is not connected to internet'
Date: Mon, 28 Sep 2026 02:18:34 +0000
Message-ID: <567724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567724
X-GitHub-Login: ninousf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

I try to install NixOS on an old computer.
After booting the installer image, the installer said a wrong error that it was not connected to internet.
Because the computer date was in 2019, SSL raised an Error on all URLs in:     
`internetCheckUrl: [ https://geoip.kde.org/v1/calamares, https://cache.nixos.org/ ]`
May be adding a http:// URL will resolve the bug ?

### Steps to reproduce

- boot a PC on installer USB image
- in the BIOS, put an old date

### Expected behaviour

An old date must not result in a 'no internet connection' error

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

not available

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
GitHub: https://github.com/NixOS/nixpkgs/issues/567724
