From: "jak-ch-ll" <jak-ch-ll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: playwright: missing dependencies for webkit
Date: Wed, 13 Aug 2025 14:03:03 +0000
Message-ID: <433406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433406
X-GitHub-Login: jak-ch-ll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When trying to run Playwright tests against Webkit, the following error occurs:

```sh
 Host system is missing dependencies to run browsers.
    Missing libraries:
        libGLESv2.so.2
        libx264.so
```

Chromium and Firefox are running fine

### Steps to reproduce

You can use https://github.com/Jak-Ch-ll/vitest-headless-issue as a basic project. It uses Vitest to run Playwright, but I did reproduce the issue with Playwright directly as well

### Expected behaviour

For tests to run against Webkit

### System metadata

  /nix/store/1g17ahbrywf6k81g86q3n71x256hi5z0-nix-info
copying path '/nix/store/1g17ahbrywf6k81g86q3n71x256hi5z0-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.167.4-microsoft-standard-WSL2, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/77lvwkfifaxaxjncjvr0fc7mwjnrdhfl-source`

### Notify maintainers

@kalekseev  @NyCodeGHG 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/433406
