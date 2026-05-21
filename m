From: "ivanisakov99" <ivanisakov99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: verible: aarch64-darwin hash mismatch
Date: Thu, 21 May 2026 14:35:24 +0000
Message-ID: <522679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522679
X-GitHub-Login: ivanisakov99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The [expected hash for aarch64-darwin](https://github.com/NixOS/nixpkgs/blob/687f05a9184cad4eaf905c48b63649e3a86f5433/pkgs/by-name/ve/verible/package.nix#L56) mismatches to the one I got from the derivation

This is [the latest commit](https://github.com/NixOS/nixpkgs/commit/5381cfa83b27cf4d26e67e7596110c8e11f01e73) to that package

### Steps to reproduce

Simply attempt to install `verible` via `home-manager`

### Expected behaviour

The hashes should match

### Screenshots

_No response_

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/icng35c17wa8234hmj907yx5y50cr2xx-verible-0.0.4023-deps.tar.drv':
         specified: sha256-Zn22un/KaHdTEA/ucaentR7t/krmnZQk3A+jfbPVYnA=
            got:    sha256-LBZpXmtqmQ+1mlOkDlI/CUue7GHGIxPAM304HMLNzs0=
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.6+1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/jzd9vz08h5b7s3rgxzpw28mpw4rxk2ra-source`


### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers


@hzeller @newAM
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/522679
