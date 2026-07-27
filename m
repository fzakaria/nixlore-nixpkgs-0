From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PrismLauncher: Needs libdecor
Date: Mon, 27 Jul 2026 21:49:26 +0000
Message-ID: <546454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546454
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Minecraft as of 26.3-snapshot-4 now runs natively on Wayland by default - But it won't get window decorations without libdecor properly set up within the application, at least on Gnome.

### Steps to reproduce

Install a Minecraft Game of at least that version or higher.

### Expected behaviour

Window Decroations

### Screenshots

https://github.com/user-attachments/assets/9f298c88-d1dd-481d-9245-9e64014f693d

### Relevant log output
```console
Nothing Relevant
```
### Additional context

I overrode the game with
`(pkgs.prismlauncher.override { additionalLibs = [ pkgs.libdecor ]; })`
And instead of silently failing to get decorations, I get generic, non-themed decorations, and the message `Failed to load plugin 'libdecor-gtk.so'`

### System metadata

✔ >>  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.4, NixOS, 26.05 (Yarara), 26.05.20260724.597283a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/8f0lb3wmc172l9zk9rpcwlz39hxzqdxp-source`

### Notify maintainers

@Minion3665 @Scrumplex @getchoo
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
GitHub: https://github.com/NixOS/nixpkgs/issues/546454
