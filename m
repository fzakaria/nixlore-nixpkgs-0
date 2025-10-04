From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: davinci-resolve: segfaulting
Date: Sat, 04 Oct 2025 06:44:34 +0000
Message-ID: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Trying to load a project causes a Segfault

I also have issues with video previews missing when trying to import clips.

### Steps to reproduce

NixOS version: 25.11.20250910.ab0f360

Create any project.
Restart app.
Load said project.
App seemly freezes.
Check log files.

### Expected behaviour

Loads project

### Screenshots

Here's a picture of the lack of video preview, you can see it's detected the frame rate and frame size, so it's not treating it as audio only.

https://github.com/user-attachments/assets/ac13d9a9-b312-4514-891a-c0fd6e1eb9d7

### Relevant log output
```console
loading project log: https://gist.github.com/YellowOnion/3f88d010896e4177de3869433c4762c5

failed to preview video log: https://gist.github.com/YellowOnion/dd0399cdba54b27fead6e2ed741aa04e
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.6, NixOS, 25.11 (Xantusia), 25.11.20250910.ab0f360`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(daniel): `""`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/store/9rfm3gjhphdvi7qnzdsi7piw1gi4c8vp-source`

### Notify maintainers

@amarshall
@jshcmpbll
@orivej
@XBagon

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
GitHub: https://github.com/NixOS/nixpkgs/issues/448456
