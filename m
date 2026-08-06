From: "Raposa-Coltran" <Raposa-Coltran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Parabolic: program provided name clearly incorrect
Date: Thu, 06 Aug 2026 22:25:03 +0000
Message-ID: <550019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550019
X-GitHub-Login: Raposa-Coltran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

parabolic when installed provides the package `org.nickvision.tubeconverter`, the name of the flatpak package, this seems to me to be a packaging error, and that the correct package name would simply have been `parabolic`, as seems to better match the convention with nixpkg repackages of flatpak apps, eg with bottles, warehouse, etc

### Steps to reproduce

install the package nixpkgs.parabolic from nixpkgs

### Expected behaviour

the program should be able to be started with the command `parabolic`

### Screenshots

https://github.com/user-attachments/assets/757dc0da-f465-4b5d-81ac-4a28d98a4546

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3+deb13-amd64, Debian GNU/Linux, 13 (trixie), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.26.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/wq13ddg1wii8p8nraa31rqq1zq070cvs-nixpkgs/nixpkgs`

### Notify maintainers

@getchoo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/550019
