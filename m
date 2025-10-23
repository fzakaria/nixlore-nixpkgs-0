From: "Saiv46" <Saiv46@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lutris (mbedtls_2 dependency)
Date: Thu, 23 Oct 2025 19:01:31 +0000
Message-ID: <454995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454995
X-GitHub-Login: Saiv46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

[lutris](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/applications/misc/lutris/fhsenv.nix#L106) depends on `mbedtls_2`, which have been EOL'd by bef41c7

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

Hydra is unavailable at this time (`ERROR: canceling statement due to statement timeout`)

### Relevant log output

```console
error: Package ‘mbedtls-2.28.10’ in /nix/store/a7aqxhmxwyximn46rqw9n5443yxnpsy5-nixos-25.05/nixos/pkgs/development/libraries/mbedtls/generic.nix:68 is marked as insecure, refusing to evaluate.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.53, NixOS, 25.05 (Warbler), 25.05.811497.33c6dca0c0cb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/a7aqxhmxwyximn46rqw9n5443yxnpsy5-nixos-25.05/nixos`

### Notify maintainers

@Madouura @Steinhagen

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/454995
