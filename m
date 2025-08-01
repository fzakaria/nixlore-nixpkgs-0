From: "Alessandro-Barbieri" <Alessandro-Barbieri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.cvxopt
Date: Fri, 01 Aug 2025 22:53:07 +0000
Message-ID: <430236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430236
X-GitHub-Login: Alessandro-Barbieri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

override blas and lapack with amd-blis and amd-libflame

```
      (self: super: {
          blas =
            super.blas.override {
              blasProvider = self.amd-blis;
            };
          lapack =
            super.lapack.override {
              lapackProvider = self.amd-libflame;
            };
})
```

try to install cvxopt

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
https://gist.github.com/Alessandro-Barbieri/36cffd8c555ca3b0b7c3a9a69ef6128a
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0-1007-realtime, NixOS, 25.05 (Warbler), 25.05.806796.92c2e04a4755`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/cgfhd6dvaml5h4863wybi63ryp6mwy2f-nixos-25.05/nixos`


### Notify maintainers

@edwtjo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/430236
