From: "sharpchen" <sharpchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dotnet10: `dotnet new gitattributes` emits no file
Date: Wed, 21 Jan 2026 15:56:57 +0000
Message-ID: <482328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482328
X-GitHub-Login: sharpchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

No file was created after `dotnet new gitattributes`

Original: https://github.com/dotnet/sdk/issues/52307#issuecomment-3774948372

### Steps to reproduce

```console
$ dotnet --version
10.0.102
$ dotnet new gitattributes
The template "dotnet gitattributes file" was created successfully.
$ # .gitattributes is not created
```


### Expected behaviour

creates .gitattributes file

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
- host os: `Linux 6.6.87.2-microsoft-standard-WSL2, NixOS, 26.05 (Yarara), 26.05.20260109.5f02c91`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.31.2+2`
- channels(root): `"nixos-24.11, nixos-wsl"`
- nixpkgs: `/nix/store/w85m7nzs0czxvjqhks0apmh5lfbgqccp-source`

### Notify maintainers

@kuznero @mdarocha @corngood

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
GitHub: https://github.com/NixOS/nixpkgs/issues/482328
