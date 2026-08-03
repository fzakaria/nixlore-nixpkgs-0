From: "Lippiece" <Lippiece@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bottles: gamescope crashes itself and kwin
Date: Mon, 03 Aug 2026 13:08:48 +0000
Message-ID: <548816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548816
X-GitHub-Login: Lippiece
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When I enable gamescope in a bottle and run something, everything freezes. Then kwin restarts and reports a crash. gamescope also crashes. Looks like the whole `graphical.target` has to be restarted.

### Steps to reproduce

1. Create a bottle.
2. Enable gamescope.
3. Run anything.

### Expected behaviour

Program runs with gamescope working

### Screenshots

Details

https://github.com/user-attachments/assets/fb817d96-537a-4e20-bd25-0174677405a9

### Relevant log output

https://gist.github.com/Lippiece/55dfe76c9f5c794a00a91997009ae30b

### Additional context

Please note I don't see [this](https://github.com/ValveSoftware/gamescope/issues/1451) behaviour. I can run `gamescope vkcube`. So far, I can see this happening. I can even run the command line from crash log of gamescope.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.5, NixOS, 26.11 (Zokor), 26.11.20260730.1559d3d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/lippiece/.config/nix/nix.conf:/nix/store/90szrpady320cmk62sn2ac7va7z6gls9-kglobalacceld-6.7.3/etc/xdg/nix/nix.conf:/home/lippiece/.config/kdedefaults/nix/nix.conf:/nix/store/gbpjjisjvsl31204c1iq4g91sspgj2bd-plasma-workspace-6.7.3/etc/xdg/nix/nix.conf:/nix/store/dnz4ygf8sbkwvfsjkq5093r564hl2q9y-baloo-6.28.0/etc/xdg/nix/nix.conf:/home/lippiece/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/lippiece/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/lippiece/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/lippiece/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/m9gfpnfrwdhr2cqakrfki9p73rjlfqgd-lix-2.95.2/share`
 - channels(root): `""`
 - nixpkgs: `/home/lippiece/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

@psydvl @Gliczy @XBagon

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
GitHub: https://github.com/NixOS/nixpkgs/issues/548816
