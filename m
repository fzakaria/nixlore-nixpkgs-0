From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qgis: crash when opening file chooser
Date: Sat, 06 Jun 2026 19:56:52 +0000
Message-ID: <528925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528925
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Clicking *Open Project* or *Save Project* causes QGIS to crash.

### Steps to reproduce

1. Run `qgis`.
2. Click *Open Project*.

### Expected behaviour

1. A file chooser is displayed

### Screenshots

_No response_

### Relevant log output

```console
(qgis:286416): GLib-GIO-ERROR **: 12:41:01.878: Settings schema 'org.gtk.Settings.FileChooser' is not installed
[1]    286416 IOT instruction (core dumped)  qgis
```

### Additional context

Related: #495741

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.34, NixOS, 26.05 (Yarara), 26.05.1183.6b316287bae2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nix-math, nixos-26.05, nixos-hardware, nixseparatedebuginfod, unstable"`
 - nixpkgs: `/nix/store/qxz469l4pfyg9i0ssch3jwll7k5faq6m-nixos-26.05/nixos`

### Notify maintainers

@imincik @autra @l0b0 @nh2 @nialov @sikmir @willcohen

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
GitHub: https://github.com/NixOS/nixpkgs/issues/528925
