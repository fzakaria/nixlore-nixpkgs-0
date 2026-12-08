From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: duplicati: unfree package marked as free
Date: Tue, 08 Dec 2026 14:57:43 +0000
Message-ID: <599373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599373
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

duplicati 2.4.1.0 is [marked as lgpl21](https://github.com/NixOS/nixpkgs/blob/9d4988fd1f653be688ea73f7f60518519541a3f2/pkgs/by-name/du/duplicati/package.nix#L177), but the upstream project has some files licensed under MIT and other files under proprietary license (See [README](https://github.com/duplicati/duplicati?tab=readme-ov-file)). 

Their [Wikipedia page](https://en.wikipedia.org/wiki/Duplicati) says the license change happened March 2024.

### Steps to reproduce

Look at the files

### Minimal reproducer

```nix

```

### Expected behaviour

The nixpkgs derivation should only build the non-proprietary parts of duplicati and mark the package as MIT, or build the proprietary parts and mark the package as `AND [ mit unfree ]`.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

Not relevant

### Notify maintainers

@nyanloutre @Bot-wxt1221 @puiyq 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/599373
