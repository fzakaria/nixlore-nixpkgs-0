From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grayjay: confirm update url can/should pin `refs/tags/v10`
Date: Mon, 12 Jan 2026 12:18:29 +0000
Message-ID: <479321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479321
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

This issue started as reporting a version mismatch between the release and what's reported by the UI + double checking if the updater with the pinned URL works. After a bit of digging it looks like the frontend is still versioned `1.10`.

This is the part pinned `refs/tags/v10`
https://github.com/NixOS/nixpkgs/blob/ffbc9f8cbaacfb331b6017d5a5abb21a492c9a38/pkgs/by-name/gr/grayjay/package.nix#L184

So just to double check, does pinning that tag still allow the updater to auto update beyond "v10"? Cheers

---

Old details:

Info page reports version 10 for grayjay launching from `/nix/store/1p7c51yzkm5ap76478fsi02xdp6q0jcz-grayjay-13`

https://github.com/user-attachments/assets/e34f8de2-ef74-4e29-b532-5a28eef1aa14

Source:

https://gitlab.futo.org/videostreaming/Grayjay.Desktop/-/blob/4cb6faba6aae94cc73c9fc3b186c01106bd2a43c/Grayjay.ClientServer/Settings/GrayjaySettings.cs#L345-346

https://gitlab.futo.org/videostreaming/Grayjay.Desktop/-/blob/4cb6faba6aae94cc73c9fc3b186c01106bd2a43c/Grayjay.ClientServer/Constants/App.cs#L7

https://gitlab.futo.org/videostreaming/Grayjay.Desktop/-/blob/4cb6faba6aae94cc73c9fc3b186c01106bd2a43c/Grayjay.ClientServer/Grayjay.ClientServer.csproj#L11

### Steps to reproduce

`NIXPKGS_ALLOW_UNFREE=1 nix run github:nixos/nixpkgs#grayjay --impure` -> Check Info

### Expected behaviour

See v13

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 26.05 (Yarara), 26.05.20251230.cad22e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/lv4kcr2y4b9k4ynhkga157507zxf372b-source`

### Notify maintainers

@kruziikrel13 @samfundev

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
GitHub: https://github.com/NixOS/nixpkgs/issues/479321
