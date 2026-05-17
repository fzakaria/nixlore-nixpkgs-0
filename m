From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] [python-updates] python3: 3.13 -> 3.14
Date: Sun, 17 May 2026 21:10:02 +0000
Message-ID: <521373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We update the major python3 version from 3.13 to 3.14. This change is planned for the first staging cycle after NixOS 26.05 is branched.

Important changes:
- `setuptools` updated beyond 82.0, which removes `pkg_resources`
- `setuptools_80` pinned for packages who can't make the jump yet (for pkg_resources and some distutils api breakage in copy_file)

Hydra jobset: https://hydra.lossy.network/jobset/nixpkgs/python-updates
Eval report: https://shells.darmstadt.ccc.de/~hexa/38076.html

---
GitHub: https://github.com/NixOS/nixpkgs/pull/521373
base-commit: 0b45f19bd6f5c019df5d934e15e1a32fbcbe45dd
