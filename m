From: "TwoUnderscorez" <TwoUnderscorez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: element-desktop: Can't do an Element Call
Date: Wed, 22 Apr 2026 09:04:17 +0000
Message-ID: <512307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512307
X-GitHub-Login: TwoUnderscorez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When pressing the call button, the app should bring up a menu with "Legacy Call" and "Element Call", but it doesn't. The app will start a legacy call.
Works fine on Ubuntu and Windows.
I can however start an Element Call from another client and answer it on NixOS and that works fine.

### Steps to reproduce

1. Select a user to chat with.
2. Press the call button.

### Expected behaviour

The app should show a menu to select Legacy Call or Element Call.

### Screenshots

https://github.com/user-attachments/assets/5e17f811-0d0f-4e61-8e44-32630515493d

### Relevant log output
```console

```
### Additional context

- I have a self hosted matrix instance.
- Element calls work fine with the desktop client when the other side initiates the Element Call.
- Element calls work fine when using my self hosted element-web.
- Element calls work fine when using element-web at https://app.element.io/#/welcome
I'm not saying that it can't be a misconfiguration on my end, I just think that it's unlikely.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.22, NixOS, 25.11 (Xantusia), 25.11.20260417.c7f4703`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `/nix/store/x6syzklc01b6hqdbf4dgs2ilg4gs21qh-source`

### Notify maintainers

@Ma27 @fadenb @mguentner @D4ndellion @NickCao @teutat3s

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
GitHub: https://github.com/NixOS/nixpkgs/issues/512307
