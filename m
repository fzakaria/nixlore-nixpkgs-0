From: "camelpunch" <camelpunch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bitwig-studio: onset detection no longer works
Date: Sun, 11 Jan 2026 23:15:56 +0000
Message-ID: <479180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479180
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Onset detection appears to no longer work on the latest Bitwig Studio 5.3.13.

This was previously fixed in [the PR that upgraded to 5.2.7](https://github.com/NixOS/nixpkgs/pull/360198) with use of Bubblewrap. I'm not sure why that solution appears to no longer be sufficient. Perhaps @polygon has some ideas?  

### Steps to reproduce

- Install bitwig-studio5
- Drag a sample into an audio track
- Click Onsets



### Expected behaviour

There should be markers indicating the start of each onset in the sample, such as those on [this page](https://www.bitwig.com/userguide/latest/event_menu_functions/).

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.64, NixOS, 26.05 (Yarara), 26.05.20260108.3497aa5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.30.3+1`
 - channels(root): `"nixos-22.11, nixos-unstable"`
 - channels(andrew): `"home-manager, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/aqhcr0kv7d91rfm0ca77rbakjk5gkbq6-source`

### Notify maintainers

@bfortz
@michalrus
@mrVanDalo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/479180
