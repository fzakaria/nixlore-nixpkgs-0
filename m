From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jq: apply CVE patches
Date: Tue, 14 Apr 2026 15:43:46 +0000
Message-ID: <510006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510006
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply upstream patches for several CVEs:

* Fixes https://github.com/NixOS/nixpkgs/issues/509905 ([CVE-2026-39979](https://nvd.nist.gov/vuln/detail/CVE-2026-39979))
* Fixes https://github.com/NixOS/nixpkgs/issues/509906 ([CVE-2026-33947](https://nvd.nist.gov/vuln/detail/CVE-2026-33947))
* Fixes https://github.com/NixOS/nixpkgs/issues/509907 ([CVE-2026-33948](https://nvd.nist.gov/vuln/detail/CVE-2026-33948))
* Fixes https://github.com/NixOS/nixpkgs/issues/509911 ([CVE-2026-32316](https://nvd.nist.gov/vuln/detail/CVE-2026-32316))
* Fixes https://github.com/NixOS/nixpkgs/issues/509929 ([CVE-2026-40164](https://nvd.nist.gov/vuln/detail/CVE-2026-40164))
* Note that https://github.com/NixOS/nixpkgs/issues/509930 ([CVE-2026-39956](https://nvd.nist.gov/vuln/detail/CVE-2026-39956)) was closed as it doesn't apply to any released versions.

The patch for CVE-2026-33947 was edited to exclude the `tests` directory, as otherwise it wouldn't apply.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/510006
base-commit: 30df21068d0c96d72a5eb7b00b623377c7b292af
