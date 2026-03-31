From: "rotonott" <rotonott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.kinfocenter: Network Interfaces page fails to load because aha is missing
Date: Tue, 31 Mar 2026 11:04:36 +0000
Message-ID: <505269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505269
X-GitHub-Login: rotonott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Missing runtime dependency `aha` in kinfocenter

Opening KInfoCenter and selecting the Network Interfaces tab fails with "Could not load page content". The error message says: "The aha tool is required to display this page, but could not be found."

### Steps to reproduce

1. Open kinfocenter
2. Open the "Network Interfaces" tab

### Expected behaviour

Network interfaces should display

### Screenshots

https://github.com/user-attachments/assets/e50735ad-028f-4829-bce0-8a74cb89635d

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.10, NixOS, 26.05 (Yarara), 26.05pre971119.8110df5ad7ab`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/275yhci54xzfhis2rrkaqsqpa5bjkprb-nixos/nixos`

### Notify maintainers

@ttuegel @FRidh @K900 @LunNova @NickCao @SuperSandro2000 @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg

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
GitHub: https://github.com/NixOS/nixpkgs/issues/505269
