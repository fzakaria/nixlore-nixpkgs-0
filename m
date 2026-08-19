From: "AstroSnail" <AstroSnail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: editres: fails to fetch widget tree
Date: Wed, 19 Aug 2026 12:39:08 +0000
Message-ID: <554290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554290
X-GitHub-Login: AstroSnail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When I run editres, and ask it to fetch its own widget tree, it fails, claiming a protocol mismatch. This happens when I point it at other Xt windows too, such as xterm.

### Steps to reproduce

- `nix run nixpkgs#editres`
- Commands -> Get Tree
- Click anywhere on the editres window
- Observe the error: This version of editres uses protocol version 1.1, but the client speaks version 1.0.

### Expected behaviour

Use editres from nixos 25.11:
- `nix run github:nixos/nixpkgs/nixos-25.11#xorg.editres`
- Commands -> Get Tree
- Click anywhere on the editres window
- Observe that it renders a widget tree.

### Screenshots

Bug:

https://github.com/user-attachments/assets/7e5f8557-adf8-4e3a-9c9a-8e3cfc97d8ba

Expected:

https://github.com/user-attachments/assets/b9dd231f-af62-452f-afdd-7c91f500f8da

### Relevant log output
```console

```
### Additional context

If I use editres from nixos unstable or 26.05 to get the widget tree of xterm from nixos unstable or 26.05, the aforementioned error occurs.
If I use editres from nixos 25.11 to get the widget tree of xterm from nixos unstable or 26.05, the aforementioned error still occurs.
If I use editres from nixos unstable or 26.05 to get the widget tree of xterm from nixos 25.11, a different error occurs: Unable to unpack protocol request.

https://github.com/user-attachments/assets/115b33b5-4a82-4a3b-b92e-dafec8357d77

If I use editres from nixos 25.11 to get the widget tree of xterm from nixos 25.11, it works as expected.

https://github.com/user-attachments/assets/56050764-c15e-4e5c-9d32-8526c1976895

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.44, NixOS, 26.11 (Zokor), 26.11pre1057639.0ae2bc1419c3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/fpzdcg9ppmyj7fskii0il66951clj5gv-nixos/nixos`

### Notify maintainers

There are no maintainers?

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
GitHub: https://github.com/NixOS/nixpkgs/issues/554290
