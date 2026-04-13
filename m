From: "ChemicalCarnivore" <ChemicalCarnivore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre: ebook-viewer and editor do not work
Date: Mon, 13 Apr 2026 17:55:18 +0000
Message-ID: <509646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509646
X-GitHub-Login: ChemicalCarnivore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When I try to open the ebook-viewer or editor, through the gui or by way of the terminal, nothing actually opens.

In the terminal, the only output is "Note 'webEngineArgs' are overridden by QTWEBENGINE_CHROMIUM_FLAGS" (which I do not see set in my environment). 

Happens on both stable and unstable.

### Steps to reproduce

Attempt to open an ebook for viewing.

### Expected behaviour

The ebook viewer should open and I should be able to reed the ebook.

### Screenshots

_No response_

### Relevant log output

```console
Note 'webEngineArgs' are overridden by QTWEBENGINE_CHROMIUM_FLAGS
```

### Additional context

I think might be an upstream qt issue or something but not sure how to really debug.

I am on nvidia drivers. 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.21, NixOS, 26.05 (Yarara), 26.05.20260409.4c1018d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/anvdcc2arw7kqrvwnidvhw6ypkkvws68-source`

### Notify maintainers

@pSub @sempiternal-aurora 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/509646
