From: "720Florian" <720Florian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: audacity
Date: Fri, 23 Oct 2026 16:35:46 +0000
Message-ID: <577938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577938
X-GitHub-Login: 720Florian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Use NixOS unstable (26.11).
2. Add `audacity` to `environment.systemPackages`.
3. Run `sudo nixos-rebuild switch --flake /etc/nixos#nixos`.
4. The build fails while compiling `audacity-4.0.0`.

### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

https://hydra.nixos.org/build/350346025

### Relevant log output

```console
error: reference to 'Type' is ambiguous
candidate 1: 'enum class muse::extensions::Type'
candidate 2: 'struct QQmlPrivate::AOTLookupValidation::Type'

The error occurs in generated QML cache C++ files. The build uses
qtdeclarative-6.12.0.
```

### Additional context

Disclosure: I used ChatGPT to help draft this report. I reviewed the text and checked the technical details against my build log.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.56, NixOS, 26.11 (Zokor), 26.11.20261015.fe13242`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"home-manager-25.11.tar.gz, nixos-25.11, nixos-unstable"`
 - nixpkgs: `/nix/store/2g1ydkkflg5kl8hb1f8js0s0p9v4gl53-source`

### Notify maintainers

@johnrichardrinehart 

@veprbl 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/577938
