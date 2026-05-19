From: "GDSwain" <GDSwain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fastmail-desktop
Date: Tue, 19 May 2026 18:13:29 +0000
Message-ID: <522020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522020
X-GitHub-Login: GDSwain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

Add to package list. Rebuild.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
curl: (22) The requested URL returned error: 404
cannot download Fastmail-1.1.0.AppImage
```

### Additional context

_No response_

### System metadata

xxxx@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/sgz04vy3x5cvg9kqq9vlm93qi1n2pb6k-stdenv-linux
copying path '/nix/store/sgz04vy3x5cvg9kqq9vlm93qi1n2pb6k-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.83, NixOS, 25.11 (Xantusia), 25.11.9840.a4bf06618f0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/9df564facn4vqsg8w5sw8k3g82wha28s-nixos-25.11/nixos`

### Notify maintainers

@nekowinston @Enzime 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/522020
