From: "AKA-Mae" <AKA-Mae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: easyeffects: QLocalSocket Device Does Not Open
Date: Sun, 15 Mar 2026 23:42:18 +0000
Message-ID: <500246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500246
X-GitHub-Login: AKA-Mae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Easyeffects does not launch, gives an error:
`QIODevice::write (QLocalSocket): device not open`

I have tried restarting and running updates on NixOS, but no change
It was working fine the other day, but randomly today is giving this error

### Steps to reproduce

1. Add easyeffects package to your config and rebuild NixOS
2. Launch `easyeffects`
3. Receive `QIODevice::write (QLocalSocket): device not open` error and easyeffects does not open

### Expected behaviour

Easyeffects launches without error

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I reported [this issue on the easyeffects github](https://github.com/wwmm/easyeffects/issues/4928) first, but learned it is an issue specifically with the NixOS build because it works fine with the flatpak

### System metadata

```
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/sssvxa07z9kc6dlwvcn9635bfh9zm0cd-nix-info
copying path '/nix/store/sssvxa07z9kc6dlwvcn9635bfh9zm0cd-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.76, NixOS, 25.11 (Xantusia), 25.11.20260314.e9f278f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/adk700gba6vbkzbni7sqpwv6vwsni1qr-nixos-25.05/nixos`
```

### Notify maintainers

@getchoo @Aleksanaa @Gliczy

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
GitHub: https://github.com/NixOS/nixpkgs/issues/500246
