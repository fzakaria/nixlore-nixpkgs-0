From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: element-desktop: no tray icon
Date: Tue, 16 Sep 2025 21:56:41 +0000
Message-ID: <443580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443580
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

`element-desktop` built in nixpkgs now has no tray icon, maybe since https://github.com/element-hq/element-desktop/pull/2497 is merged.

### Steps to reproduce

1. `nix eval github:NixOS/nixpkgs/nixos-25.05#element-desktop`, get `«derivation /nix/store/nnmzq4j7xwilghn6bqfaq4vp2w6m697l-element-desktop-1.11.111.drv»`.
2. `nix build /nix/store/nnmzq4j7xwilghn6bqfaq4vp2w6m697l-element-desktop-1.11.111.drv^out`, will download from `cache.nixos.org`.
3. `ls ./result/share` and there is no folder named `icons`. If start element-desktop, no icon in tray.

### Expected behaviour

Accoroding to https://github.com/element-hq/element-desktop/pull/2497 , electron should generate all icons during build, but it did not. I am not familiar with Node.js and have no idea how to fix it.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.16.7-xanmod1, NixOS, 25.05 (Warbler), 25.05`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.28.5`
- nixpkgs: `/nix/store/q6v5g4ril3gp5h0w9ijgjb1sfdnnk30f-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/443580
