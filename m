From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: compatibility tools missing fonts - displays missing character squares
Date: Wed, 03 Jun 2026 02:00:17 +0000
Message-ID: <527373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527373
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

There is no text it's all white empty rectangles. Running with strace it's coming back with Pango warnings saying that Noto fonts is missing (think it's just the default font). There's not much else that I could find in the app's logs.

### Steps to reproduce

Command: `steamtinkerlaunch compat add`

Or in Nix:  `programs.steam.extraCompatPackages = with pkgs; [ steamtinkerlaunch ];`

Then run a game with the SteamTinkerLaunch proton version.

### Expected behaviour

Text loads in like it does normally.

Working outside of Steam: `steamtinkerlaunch settings`

### Screenshots

https://github.com/user-attachments/assets/84605fdb-38a2-4e4c-b591-640d64ac82b6

### Relevant log output
```console
(yad:382120): Pango-WARNING **: 20:54:36.575: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans Bold 12'

(yad:382120): Pango-WARNING **: 20:54:36.575: font_face status is: file not found

(yad:382120): Pango-WARNING **: 20:54:36.575: scaled_font status is: file not found

(yad:382120): Pango-WARNING **: 20:54:36.575: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans Bold 12'

(yad:382120): Pango-WARNING **: 20:54:36.575: font_face status is: file not found

(yad:382120): Pango-WARNING **: 20:54:36.575: scaled_font status is: file not found

(yad:382120): Pango-WARNING **: 20:54:36.576: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans 9.999'

(yad:382120): Pango-WARNING **: 20:54:36.576: font_face status is: file not found

(yad:382120): Pango-WARNING **: 20:54:36.576: scaled_font status is: file not found

(yad:382120): Pango-WARNING **: 20:54:36.577: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans 9.999'

(yad:382120): Pango-WARNING **: 20:54:36.577: font_face status is: file not found

(yad:382120): Pango-WARNING **: 20:54:36.577: scaled_font status is: file not found

(yad:382120): Pango-WARNING **: 20:54:36.578: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans Italic 9.999'

(yad:382120): Pango-WARNING **: 20:54:36.578: font_face status is: file not found

(yad:382120): Pango-WARNING **: 20:54:36.578: scaled_font status is: file not found

(yad:382120): Pango-WARNING **: 20:54:36.578: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans Italic 9.999'

(yad:382120): Pango-WARNING **: 20:54:36.578: font_face status is: file not found

(yad:382120): Pango-WARNING **: 20:54:36.578: scaled_font status is: file not found

(yad:382120): Pango-WARNING **: 20:54:36.579: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans Bold Italic 9.999'

(yad:382120): Pango-WARNING **: 20:54:36.579: font_face status is: file not found

(yad:382120): Pango-WARNING **: 20:54:36.579: scaled_font status is: file not found

(yad:382120): Pango-WARNING **: 20:54:36.579: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans Bold Italic 9.999'

(yad:382120): Pango-WARNING **: 20:54:36.579: font_face status is: file not found

(yad:382120): Pango-WARNING **: 20:54:36.579: scaled_font status is: file not found
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.9-zen2, NixOS, 26.05 (Yarara), 26.05.20260523.64c08a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/81sr43harc753claf8bzyv3mrnjzq652-source`

### Notify maintainers

@Atemu
@K900
@mkg20001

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
GitHub: https://github.com/NixOS/nixpkgs/issues/527373
