From: "ecotechie" <ecotechie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox: emojies don't load on v148
Date: Fri, 06 Mar 2026 00:53:50 +0000
Message-ID: <497039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497039
X-GitHub-Login: ecotechie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I have tried both Firefox and LibreWolf, and neither load emojies after upgrading to v178. Chormium forks do just fine.

### Steps to reproduce

For illustrative purposes, I will add a series of emoji and include a screenshot of how they are displayed: (😀🙁😡💀). Other characters still display correctly: (β❖♞䷲⎈𐘢𓀺இ). My computer otherwise displays emoji correctly. The issue persists after disabling extensions, and has persisted between computer restarts.

I have a Linux Mint machine and the emojies show up fine on Firefox v178.

Here is a screenshot of what I see on Firefox and LibreWolf:

https://github.com/user-attachments/assets/d0356e92-813d-40a2-8fde-b8b9316738e2

### Expected behaviour

It would look like the screenshot, as it does on Chrome...

### Screenshots

Screenshot from Chrome:
https://github.com/user-attachments/assets/cc8c6e90-c5d3-407c-9fa3-53c23952c010

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.18.15, NixOS, 26.05 (Yarara), 26.05.20260304.80bdc1e`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.31.3`
- nixpkgs: `/nix/store/4cbg4rsanwlrgpgrw1926lxhy1723k70-source`

### Notify maintainers

Firefox: @booxter @mweinelt
LibreWolf: @DominicWrege @fpletz @Hythera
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
GitHub: https://github.com/NixOS/nixpkgs/issues/497039
