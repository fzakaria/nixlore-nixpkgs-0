From: "Random-Scientist" <Random-Scientist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KeePassXC: No hardware key (yubikey) option on darwin
Date: Thu, 14 May 2026 22:15:05 +0000
Message-ID: <520227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520227
X-GitHub-Login: Random-Scientist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

KeePassXC as installed by nixpkgs on darwin doesn't seem to have support for hardware keys enabled.

### Steps to reproduce

* Install KeePassXC from nixpkgs on darwin (in my case through home manager but i doubt a system installation is any different)
* Observe lack of hardware key support.

### Expected behaviour

hardware key options to be present as documented by KeePassXC.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This may be a duplicate of #241103 but i am confident enough that it isn't to open a separate issue (talking to a USB device seems a lot more doable without codesigning compared to talking to a proprietary apple authentication api)

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.4.0, macOS 26.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.7+1`
 - nixpkgs: `/nix/store/vp1i814m5cqfzh22bl76s1k9bc8iikkv-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@SigmaSquadron
@ryand56
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/520227
