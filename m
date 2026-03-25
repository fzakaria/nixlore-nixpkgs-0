From: "BlueDrink9" <BlueDrink9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[25.11]_Update_Request:_kdePackages.plasma-desktop_6.5.5_?= =?utf-8?q?=E2=86=92_6.5.6?=
Date: Wed, 25 Mar 2026 19:48:21 +0000
Message-ID: <503488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503488
X-GitHub-Login: BlueDrink9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Package name

kdePackages.plasma-desktop

### Upstream version

6.5.6

### Nixpkgs version

6.6.3

### Changelog

https://kde.org/announcements/changelogs/plasma/6/6.5.5-6.5.6/

### Additional context

This is a request to backport the bugfix version of the core plasma package, since the unstable version bumps a feature release (which for such a core, large package, comes with a whole bunch of other potentially unwanted, breaking or unprepared-for changes)

In my case this fixes a months old bug preventing the use of tiling window manages with Plasma, which is stopping me updating from nixos 25.05

### Notify maintainers

@ttuegel @FRidh @K900 @LunNova @NickCao @SuperSandro2000 @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/503488
