From: "HypertextEye" <HypertextEye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Backport_to_Stable:_hyprland_0.55.3_=E2=86=92_0.55.4?=
Date: Tue, 23 Jun 2026 20:30:55 +0000
Message-ID: <534732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534732
X-GitHub-Login: HypertextEye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Package name

hyprland

### Version in unstable

0.55.4

### Version in stable

0.55.3

### Reasoning for backport

Hyprland 0.55.3 has a known issue that causes Hyprland to crash on monitor disconnect. This is a serious stability issue. Updating to 0.55.4 should resolve the issue according to upstream. 
Release Notes: [Hyprland 0.55.4 Release Notes](https://github.com/hyprwm/Hyprland/releases/tag/v0.55.4)
Fix details: [hyprwm/Hyprland#15048](https://github.com/hyprwm/Hyprland/pull/15048)

### Notify maintainers

@khaneliman @johnrtitor @NotAShelf @donovanglover @fufexan

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this backport does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+in%3Atitle+backport).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+port+to+stable%22+).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/534732
