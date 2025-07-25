From: "albertodonato" <albertodonato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nordic: artifacts on expandable buttons of the top bar menu
Date: Fri, 25 Jul 2025 16:54:30 +0000
Message-ID: <428390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428390
X-GitHub-Login: albertodonato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

With the nordic theme, expandable buttons in the  top bar menu have round corners internal to the button area itself.

See the attached screenshot

### Steps to reproduce

the related config is as follows:
```nix
gnome-shell = {
  enable = true;
  theme = {
    name = "Nordic-darker";
    package = pkgs.nordic;
  };
};
gtk = {
  enable = true;
  theme = {
    name = "Nordic-darker";
    package = pkgs.nordic;
  };
};
```
### Expected behaviour

The button should be rounded on the external corners, like in the default theme

### Screenshots

https://github.com/user-attachments/assets/7cb779c4-c4b1-40b1-b4a6-78781bbe5445

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.7, NixOS, 25.05 (Warbler), 25.05.20250721.92c2e04`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/fsfmxh9ls5a0p78ixchmi32axb8gsll6-source`

### Notify maintainers

@romildo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/428390
