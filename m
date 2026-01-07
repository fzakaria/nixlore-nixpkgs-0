From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: docbook_xml_dtd_{412; 42; 43; 44; 45}
Date: Wed, 07 Jan 2026 17:55:32 +0000
Message-ID: <477815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477815
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

build `docbook_xml_dtd_412`, `docbook_xml_dtd_42`, `docbook_xml_dtd_43`, `docbook_xml_dtd_44` or `docbook_45` with `--option substituters ""`, making sure that fetches that those packages required are not in the local nix store

- for `docbook_xml_dtd_412` it's dependency `catalog.xml` fails to build
- for all packages mentioned, it fallbacks to download to `tarballs.nixos.org`


### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: cannot download catalog.xml from any mirror
```
```console
trying https://tarballs.nixos.org/sha256/0wkp5rvnqj0ghxia0558mnn4c7s3n501j99q2isp3sp0ci069w1h
```

### Additional context

The links that all fetchers use are dead.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 25.11 (Xantusia), 25.11.git.30a3c519afcf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/as3if7l0nl1r08s2zy747xm2izs011dc-nixpkgs-self`

### Notify maintainers

@Stunkymonkey (as the last person that modified those files)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/477815
