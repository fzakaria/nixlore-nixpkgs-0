From: "mrtnvgr" <mrtnvgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vcv-rack: no text, modules
Date: Thu, 12 Feb 2026 13:54:58 +0000
Message-ID: <489796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489796
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

VCV-Rack fails to render text and does not appear to have any modules installed. Other issue that's open currently describes a segmentation fault.

### Steps to reproduce

Run VCV-Rack with `nix run nixpkgs#vcv-rack --impure`

### Expected behaviour

Text renders, `Fundamentals` modules are included

### Screenshots

https://github.com/user-attachments/assets/0f4e8ee3-aaf5-4f07-9e58-9335de9a0477

https://github.com/user-attachments/assets/c43f74b8-8256-4362-b61c-31a9b4d36148

### Relevant log output
```console
*No logs*
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.8, NixOS, 26.05 (Yarara), 26.05.20260212.e719708`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(user): `""`
 - nixpkgs: `/nix/store/hdaf0jiz11xjgib1kmg69f608cdfz2bn-source`

### Notify maintainers

@nathyong @jpotier @ddelabru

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
GitHub: https://github.com/NixOS/nixpkgs/issues/489796
