From: "jjbarr" <jjbarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: perl540Packages.libapreq2
Date: Sun, 22 Feb 2026 01:32:10 +0000
Message-ID: <492914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492914
X-GitHub-Login: jjbarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

Run `nix build 'nixpkgs#perl540Packages.libapreq2'` and it should fail. Please find my logs enclosed.

[apreq2.log](https://github.com/user-attachments/files/25463114/apreq2.log)

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
I was unable to determine the hydra job status or log because hydra's search is presently broken and I wasn't able to locate libapreq2 by hand.
```

### Additional context

I'm using flakes, so there are no channels in the output of nix-info

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.3, NixOS, 25.11 (Xantusia), 25.11.20260220.c217913`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/59c65vmrl55gcgqaam9pxrcvqkrgvd9g-source`


### Notify maintainers

There are no maintainers for apreq2 at this time.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/492914
