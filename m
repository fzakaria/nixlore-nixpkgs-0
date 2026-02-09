From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python 3.10 removal
Date: Mon, 09 Feb 2026 18:17:10 +0000
Message-ID: <488818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488818
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For NixOS 26.05 we are going to remove Python 3.10, because it will run out of support during the 26.05 release cycle.

Please move the following packages off of `python310` or `python310Packages` immediately. Ideally to `python3` or `python3Packages`.

- [x] circus (@GaetanLepage) https://github.com/NixOS/nixpkgs/pull/488849
- [x] mbutil (@sikmir) https://github.com/NixOS/nixpkgs/pull/488835
- [x] pixel2svg (@auroraanna) https://github.com/NixOS/nixpkgs/pull/487923
- [x] ldmud (@cpu) https://github.com/NixOS/nixpkgs/pull/489427
- [x] kluctl (@sikmir, @netthier) https://github.com/NixOS/nixpkgs/pull/490467
- [x] bulk_extractor (unmaintained) https://github.com/NixOS/nixpkgs/pull/489434
- [x] banana-vera (@Sigmanificient) https://github.com/NixOS/nixpkgs/pull/488888

---
GitHub: https://github.com/NixOS/nixpkgs/issues/488818
