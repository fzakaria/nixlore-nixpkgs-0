From: "mjc" <mjc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: github-copilot-cli: 1.0.4 update broke the app entirely
Date: Sun, 15 Mar 2026 20:33:12 +0000
Message-ID: <500198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500198
X-GitHub-Login: mjc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

#499180 got merged and now I get this:

```
❯ copilot
error: unknown option '--no-warnings'

Try 'copilot --help' for more information.
```

before it was still pretty broken (shells launched by it would not work) but now it doesn't launch at all.

### Steps to reproduce

update to 1.0.4, try to run copilot command.

### Expected behaviour

it should start copilot-cli instead of erroring.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.17, NixOS, 26.05 (Yarara), 26.05.20260313.c06b4ae`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.1`
 - channels(root): `"home-manager, nixos, unstable"`
 - nixpkgs: `/nix/store/2dq7fygjqxv4k5173kr1b6vimi38jjsb-source`

### Notify maintainers

@jiegec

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
GitHub: https://github.com/NixOS/nixpkgs/issues/500198
