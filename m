From: "b2ag" <b2ag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_hunspellDictsChromium.de=5FDE_3-0_=E2=86=92_3-1?=
Date: Wed, 09 Dec 2026 01:18:37 +0000
Message-ID: <599659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599659
X-GitHub-Login: b2ag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Package name

hunspellDictsChromium.de_DE

### Upstream version

3-1

### Nixpkgs version

3-0

### Changelog

_No response_

### Additional context

Hi,

upstream chromium now depends on newer hunspell dicts for (among others) de_DE. See this commit: https://github.com/chromium/chromium/commit/44b018540b0b6182df8b7c2e4407e3b49fbe0eaf .

The answers for the versions question here aren't obvious to me as the names "de_DE-3-0" and "de_DE-3-1" seem hard-coded on the chromium side and in dictionaries-chromium.nix too. Upstream uses eb106bd524eea61487644fffeec0d229fa41791a instead of cee14e319bb7603a1157bb4d1e216be64ee82b77 now and I was about to put thoses into the versions fields.

Please pin hunspellDictsChromium to eb106bd... too. And bump versions for "hy", "gl", "de-DE", "fr-FR", "hu-HU", "nb-NO", "nl-NL", "pt-BR", "ro-RO" and "ta-IN" I guess. Thanks!


BR,
Thomas

### Notify maintainers

@networkException 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599659
