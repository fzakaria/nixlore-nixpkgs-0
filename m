From: "brw" <brw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mailspring: no longer includes Mailspring.desktop
Date: Fri, 03 Jul 2026 04:23:11 +0000
Message-ID: <538021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538021
X-GitHub-Login: brw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The Mailspring package no longer includes a desktop file since https://github.com/NixOS/nixpkgs/pull/521117. Upstream only seems to include it in the [deb](https://github.com/Foundry376/Mailspring/blob/4e42bfe185528ce0685573f3459233a47f57d588/app/build/build.js#L422) and [rpm](https://github.com/Foundry376/Mailspring/blob/4e42bfe185528ce0685573f3459233a47f57d588/app/build/build.js#L455), which understandably never get created when building it from source ourselves (these steps also get [explicitly skipped](https://github.com/NixOS/nixpkgs/blob/0eb539e65647b5d0282fecc937b77144e9d7965f/pkgs/by-name/ma/mailspring/package.nix#L99)).

As a workaround it can still be launched from the CLI by running `mailspring` directly.

### Steps to reproduce

1. Install mailspring from nixpkgs-unstable/nixos-unstable
2. Observe that it can't be launched from application launchers (the GNOME one in my case) but can be launched by running `mailspring` in your shell.

### Expected behaviour

The Mailspring package should come with a desktop file so it can be started using application launchers.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.2, NixOS, 26.11 (Zokor), 26.11.20260629.b5aa0fb-patched`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/ii34d479w4208qvkzdfhzj800a2yafzm-source`



### Notify maintainers

@wrench-exile-legacy 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/538021
