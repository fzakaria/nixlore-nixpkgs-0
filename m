From: "skyeenfys" <skyeenfys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aha: Network Interfaces - Info Center - Not Pre-Installed
Date: Wed, 14 Oct 2026 17:10:48 +0000
Message-ID: <574070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574070
X-GitHub-Login: skyeenfys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Within the 'Info Center' when navigating to the 'Network Interfaces' panel it states it 'Could Not Load Page Content' as 'The aha tool is required to display this page, but could not be found'.

### Steps to reproduce

1. Boot into a fresh installation of Stable NixOS (26.05)
2. Navigate to 'Info Center' application
3. Navigate to 'Network Interfaces' panel
4. Observe 'Could Not Load Page Content'

### Minimal reproducer
```nix

```
### Expected behaviour

The aha tool assuredly would be prompted to load the page as expected however due to my newness I am unable to confirm the expected behavior.

### Screenshots

https://github.com/user-attachments/assets/ab655864-1b2d-4f90-bcc2-f37606a92fe8

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

this path will be fetched (18.7 KiB download, 59.9 KiB unpacked):
  /nix/store/l325vp92jbs1xz51vrniwq02m6wdnbyi-stdenv-linux
copying path '/nix/store/l325vp92jbs1xz51vrniwq02m6wdnbyi-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.56, NixOS, 26.05 (Yarara), 26.05.11767.7993f34ee47e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/gfivvf7ps9041ykvalv314p8g3414vcl-nixos-26.05/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/574070
