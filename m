From: "no-ej" <no-ej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freetube: Unable to read file: NotAllowedError: Failed to execute 'getFile' on 'FileSystemFileHandle': The request is not allowed by the user agent or the platform in the current context
Date: Wed, 10 Dec 2025 04:34:33 +0000
Message-ID: <469495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469495
X-GitHub-Login: no-ej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

[This](https://github.com/FreeTubeApp/FreeTube/issues/8171) is the issue

NixOS is using the latest Electron version rather than the version of Electron that FreeTube 0.23.x is compatible with which is Electron 34.

[The upstream maintatiners blame the wrong dependencies used by unofficial packages](https://github.com/FreeTubeApp/FreeTube/issues/8171#issuecomment-3633146477)

### Steps to reproduce

1. Click on Import/Export subscriptions/history
2. Import doesn't happen, export creates an empty file
3. The following error message appears
`Unable to read file: NotAllowedError: Failed to execute 'getFile' on 'FileSystemFileHandle': The request is not allowed by the user agent or the platform in the current context.`

### Expected behaviour

Data should be imported/exported

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/s3w5m3spa1g71hx0yb82lvk6394j3w5j-stdenv-linux
copying path '/nix/store/s3w5m3spa1g71hx0yb82lvk6394j3w5j-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.60, NixOS, 25.11 (Xantusia), 25.11.1056.d9bc5c7dceb3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11, nixos-unstable"`
 - nixpkgs: `/nix/store/parqzhqj7nq9kp04n8mfj7pqvfxzvixg-nixos-25.11/nixos`

### Notify maintainers

@ryneeverett @cyclic-pentane @ryand56 @SigmaSquadron @ddogfoodd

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
GitHub: https://github.com/NixOS/nixpkgs/issues/469495
