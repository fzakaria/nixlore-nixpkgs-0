From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: build failure: python3Packages.docx2python: tag has been deleted
Date: Tue, 24 Mar 2026 02:13:58 +0000
Message-ID: <502897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502897
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `nix-build -A python3Packages.docx2python`


### Relevant log output

```console
these 2 derivations will be built:
  /nix/store/c8ylgmhd8dvvdvg5kk8mjd0y2rpsq9q1-source.drv
  /nix/store/n8b10nsjjxvav300pa4c3vd9bg2m5zc7-python3.13-docx2python-4.0.0.drv
resolved derivation: '/nix/store/c8ylgmhd8dvvdvg5kk8mjd0y2rpsq9q1-source.drv' -> '/nix/store/gnsy1ab6g0q44mf4ayqx4b9h0grvm1z8-source.drv'...
building '/nix/store/gnsy1ab6g0q44mf4ayqx4b9h0grvm1z8-source.drv'...
structuredAttrs is enabled

trying https://github.com/ShayHill/docx2python/archive/refs/tags/4.0.0.tar.gz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries 
Warning: left.
  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
error: cannot download source from any mirror
error: builder for '/nix/store/gnsy1ab6g0q44mf4ayqx4b9h0grvm1z8-source.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/n8b10nsjjxvav300pa4c3vd9bg2m5zc7-python3.13-docx2python-4.0.0.drv' failed to build
@@@ [FAIL] @@@
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.8, NixOS, 26.05 (Yarara), 26.05.20260130.62c8382`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/9ddbmv9s0h6092m1fi85rv2vv32165lp-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/502897
