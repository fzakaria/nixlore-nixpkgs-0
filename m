From: "jjramsey" <jjramsey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Meshlab: Fails to launch with error "GLEW initialization failed: Missing GL version"
Date: Sat, 13 Jun 2026 20:44:57 +0000
Message-ID: <531470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531470
X-GitHub-Login: jjramsey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I found out today that Meshlab wouldn't start, and it was working before my last update, which was on Thursday of this week.

> Instead of starting, it pops up this error message in a dialog window:
>
> MeshLab was not able to start.
> Please check your Graphics drivers.
>
> Error: GLEW initialization failed: Missing GL version

I did confirm that in the NixOS snapshot taken before the upgrade, Meshlab launched just fine.


### Steps to reproduce

Just typing "meshlab" in a terminal will work.

### Expected behaviour

Meshlab should start.

### Additional context

At least on KDE, when I launch Meshlab from a terminal, I see the message "kf.windowsystem: Could not find any platform plugin" on *both* my working and non-working NixOS setups.

It's not clear to me whether the problem is with a latent Meshlab issue itself or how the package interacts with one of its dependencies.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.34, NixOS, 26.11 (Zokor), 26.11.20260606.a799d3e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/wz6pw7bm0qmj0j6n8i2craddlhj662l5-source`

### Notify maintainers

@nim65s @yzx9 @imincik @autra @l0b0 @nh2 @nialov @sikmir @willcohen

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
GitHub: https://github.com/NixOS/nixpkgs/issues/531470
