From: "Cozy64" <Cozy64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_TLP_1.9_=E2=86=92_1.10.2?=
Date: Wed, 29 Jul 2026 19:41:50 +0000
Message-ID: <547184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547184
X-GitHub-Login: Cozy64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Package name

tlp

### Upstream version

1.10.2

### Nixpkgs version

1.9

### Changelog

06.07.2026 - TLP 1.10.2 released
Version 1.10.2 provides a bug fix that restores the ability to set the charge threshold on ASUS laptops. This feature was broken by a change in kernel 7.1


04.05.2026 - TLP 1.10.1 released
Version 1.10.1 fixes a charge threshold issue on Lenovo laptops (non-ThinkPad and ThinkBook series) and the start of tlp.service on Fedora.


20.04.2026 - TLP 1.10 released
Following a successful beta phase, TLP 1.10 has been completed and published.

You can now choose which profile is used when automatic switching occurs. For example, you can set it to balanced on AC and power-saving on battery power. Support for SLPC power profiles and frequency limits on Intel Xe and Arc GPUs has been added, and charge thresholds work with newer kernels and additional hardware.

### Additional context

this package has been outdated for more than 6 months. some crucial bug fixes, like the missing battery threshold for asus laptops, relies on the latest versions. Would be nice if this gets updated to upstream's version so users can set their thresholds properly.

### Notify maintainers

@lovesegfault 


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/547184
