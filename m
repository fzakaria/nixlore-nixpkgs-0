From: "emo-mruczek" <emo-mruczek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libreoffice: Bibliography Database can't be updated
Date: Thu, 08 Oct 2026 20:34:48 +0000
Message-ID: <571867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571867
X-GitHub-Login: emo-mruczek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Can't edit the Bibliography Database in Libreoffice Writer.

### Steps to reproduce

Click Tools -> Bibliography Database -> Data
Record field is grayed out, and the Delete record returns an error

### Expected behaviour

Can edit the Bibliography Database

### Screenshots

https://github.com/user-attachments/assets/22c4a50c-131b-40ee-984c-2d4673bd1581

https://github.com/user-attachments/assets/753ac8e5-a5c5-4841-829c-43a8f1409d21

https://github.com/user-attachments/assets/070432ea-6577-4384-b437-4edd762a5843

### Relevant log output
```console
...
warn:dbaccess.core:5840:5840:dbaccess/source/core/api/RowSetCache.cxx:121: DBG_UNHANDLED_EXCEPTION in ORowSetCache exception: com.sun.star.sdbc.SQLException message: "The result set is read-only." context: dbaccess::OResultSet SQLState: HY000 ErrorCode: 0
...
```
### Additional context

_No response_

### System metadata
```
fetching path input 'path:/nix/store/5wwvz80gd6v1z981bsrvr7c1vhkyc3as-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.8-xanmod1, NixOS, 26.11 (Zokor), 26.11.20261003.a7868a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/felix/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/felix/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/felix/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/felix/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/felix/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/06j1ymvybr8z3ckwyxw1bh87ahx1i938-lix-2.95.3/share`
 - nixpkgs: `/nix/store/5wwvz80gd6v1z981bsrvr7c1vhkyc3as-source`
```
### Notify maintainers

@7c6f434c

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
GitHub: https://github.com/NixOS/nixpkgs/issues/571867
