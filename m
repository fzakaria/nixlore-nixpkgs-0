From: "cxandru" <cxandru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs nongnu packages: Nonexisting revision
Date: Sun, 24 Aug 2025 18:09:36 +0000
Message-ID: <436534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436534
X-GitHub-Login: cxandru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I get the problem:
`building nongnu-9ee5a76: error: Server does not allow request for unadvertised object 9ee5a7657a22e836618813c2e2b64a548d27d2ff`
 while trying to update my nixos install. Indeed I did nix show derivation show `/nix/store/nl2amxp9wsdz8cy7z016hpbyql8qm274-nongnu-9ee5a76.drv` and `https://git.savannah.gnu.org/git/emacs/nongnu.git` does really not list an object with that revision. 

I localized the issue to the file pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json by rgrepping in my local checkout of nixkpgs at the commit pinned in flake.lock.

I've localized the no-longer available revision to commit 368c0731984399ad0118159e60abff73d78ccf08

### Steps to reproduce

try to build any emacs packages

### Expected behaviour

revision exists

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - channels(root): `"nixos, nixpkgs"`
 - channels(earendil): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@jian-lin @NixOS/emacs 

Maybe @Vonfry is also interested in fixing this?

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
GitHub: https://github.com/NixOS/nixpkgs/issues/436534
