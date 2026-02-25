From: "manuelVo" <manuelVo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: eden: ui theming does not work
Date: Wed, 25 Feb 2026 21:10:32 +0000
Message-ID: <494154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494154
X-GitHub-Login: manuelVo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The nixpkgs verison of eden does not support the platform theme. Instead, it uses it's gray default theme. I find that using `kdePackages.plasma-integration` fixes this, but I'm unsure whether this won't pull in an undue amount of kde dependencies and if there isn't a leaner approach. @marcin-serwin since you're intending to overhaul the pkg with the forthcoming 0.2.0 release anyway I refrained from opening a PR on this.

### Steps to reproduce

1. Use a WM that supports theming with eden (e.g. plasma)
2. Open eden
-> Gray theme is used

### Expected behaviour

The WMs theme should be used

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.3, NixOS, 25.11 (Xantusia), 25.11.20260224.e764fc9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/9hfp0agnm43kz72l5lpfn9var5p0x2fa-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/494154
