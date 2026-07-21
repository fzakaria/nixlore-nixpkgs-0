From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: breitbandmessung: unable to allow submitting the location
Date: Tue, 21 Jul 2026 10:10:32 +0000
Message-ID: <544118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544118
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

everytime i allow submitting the location, i get back to the start instead of starting the measurement. if i don't allow it, the measurement starts

Demo: https://www.youtube.com/watch?v=8miH-hz7ZcY

### Steps to reproduce

1. Click Zur Einzelmessung
2. Input Data and click "Einzelmessung starten"

### Expected behaviour

it doing the measurement

### Screenshots

_No response_

### Relevant log output

The terminal output once showed this:

```console

[880717:0721/112706.139709:ERROR:storage/browser/quota/quota_database.cc:988] Could not open the quota database, resetting.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.05 (Yarara), 26.05.4659.8f0500b96605`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"agenix, home-manager-26.05.tar.gz, nixos-26.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/sv6czzdprlv55snq0rs549ddazsl7k93-nixos-26.05/nixos`


### Notify maintainers

@B4dM4n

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
GitHub: https://github.com/NixOS/nixpkgs/issues/544118
