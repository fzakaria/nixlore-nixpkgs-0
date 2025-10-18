From: "BachErik" <BachErik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains-toolbox: Unable to create KIO worker. Unknown protocol 'jetbrains'.
Date: Sat, 18 Oct 2025 16:42:06 +0000
Message-ID: <453270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453270
X-GitHub-Login: BachErik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

If I try to log in with my JetBrains account, I get redirected to a web page. This page (after I successfully logged in) opens JetBrains Toolbox. Except it does not.

### Steps to reproduce

1. Open JetBrains Toolbox
2. Click the log-in button found somewhere in the UI.
3. After logging into your JetBrains account on the opened web page, click `Open JetBrains Toolbox` prompted by your browser.
4. Get the following error: `Unable to create KIO worker. Unknown protocol 'jetbrains'.`

### Expected behaviour

To not get the error and be redirected back to the JetBrains Toolbox application

### Screenshots

https://github.com/user-attachments/assets/e6991983-827d-407a-9c8c-788572e1da21

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.53, NixOS, 25.11 (Xantusia), 25.11.20251018.44c3f43`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/f4k5qs0klxq20b8vfqy7jplffz9qpv0m-source`

### Notify maintainers

@ners

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/453270
