From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.purpose: "Failed to load the configuration page for this action: module SSO.OnlineAccounts is not installed"
Date: Fri, 23 Jan 2026 08:29:36 +0000
Message-ID: <482963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482963
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When trying to share a screeshot I've take with spectacle on nextcloud, I have the following errors:
```
Failed to load the configuration page for this action:

file:///nix/store/wawn9zn18157vs1bzrng3yx8yqx4079i-purpose-6.20.0/share/kf6/purpose/nextcloudplugin_config.qml: 12 module "SSO.OnlineAccounts" is not installed
```
### Steps to reproduce

- take a screenshot with spectacle
- click "export" > "share" > "Upload to nextcloud"
- observe the error

https://github.com/user-attachments/assets/741b221b-f023-4e35-bcf6-68c1b20c154f

### Expected behaviour

The share action complete successfully and I can upload my screenshot to my nextcloud instance

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.64, NixOS, 25.11 (Xantusia), 25.11.20260110.d030887`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/6jpqizx7l0z36vsz4zvmqyafbd77w0g8-source`

### Notify maintainers

@ttuegel @FRidh @K900 @LunNova @NickCao @SCOTT-HAMILTON @SuperSandro2000 @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg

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
GitHub: https://github.com/NixOS/nixpkgs/issues/482963
