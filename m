From: "LukeIsPhoenix" <LukeIsPhoenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discourse: discourse-math plugin returns 404 error
Date: Tue, 04 Aug 2026 00:40:06 +0000
Message-ID: <548985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548985
X-GitHub-Login: LukeIsPhoenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

The discourse-math plugin is currently non-functional due to missing mathjax and katex files. It seems that this may be due to the way nix sandboxes the build environment preventing the `discourse_math_bundle` gem from downloading the mathjax and katex files leading to a 404 error when it tries to use either to render the math expressions.

### Steps to reproduce

1. Enable discourse math plugin in the settings
2. Put any math expression into a post or reply
3. Check the browser developer console for the 404 error

### Expected behaviour

The math expression evaluates and renders via mathjax or katex

### Screenshots

https://github.com/user-attachments/assets/1446ad15-8d72-488f-8d6c-d349f974c0dc

https://github.com/user-attachments/assets/9c55c65f-9ff0-4517-a7f7-6aefb2b21dc9

https://github.com/user-attachments/assets/e6660239-aadd-4795-a9eb-1301376e9470

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.6.141, NixOS, 26.05 (Yarara), 26.05pre-git`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.7`
- nixpkgs: `/nix/store/w6n2k401dq77r3h2kb1gf14iqyrq3zgj-0pdi7nh83qszh1kd5gj2363if8d7m2jj-nixos-26.05-b51242d7d43689db2f3be91bd05d5b24fbb469c4`

### Notify maintainers

@leona-ya
@talyz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/548985
