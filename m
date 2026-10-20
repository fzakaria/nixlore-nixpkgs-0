From: "ssalggnikool" <ssalggnikool@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: discord: forced unavoidable update when launching on aarch64-darwin
Date: Tue, 20 Oct 2026 04:46:48 +0000
Message-ID: <576234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576234
X-GitHub-Login: ssalggnikool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

discord updates anyway despite the nix package disabling updates

this breaks client mods like moonlight when using `withMoonlight = true;` because they get overwritten

### Steps to reproduce

1. include discord in `environment.systemPackages`
2. open discord
3. observe how you're forced to enter your password to install an update helper tool

### Expected behaviour

updates to not be forced

### Screenshots

https://github.com/user-attachments/assets/6a7bcd8a-756a-46ca-a510-2213011d4b50

https://github.com/user-attachments/assets/67215917-6c29-4030-a2cd-eb762d4f69bd

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.9`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/fjr02205wq70r3vghhfbfzv5g97nr4ya-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@Artturin @4evy @Infinidoge @jopejoe1 @Scrumplex @sophiebsw

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576234
