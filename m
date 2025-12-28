From: "slamphear" <slamphear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tuxguitar: 1.6.6 -> 2.0.1
Date: Sun, 28 Dec 2025 06:30:38 +0000
Message-ID: <474730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474730
X-GitHub-Login: slamphear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `tuxguitar` from 1.6.6 (which is almost a year old at this point) to 2.0.1. SWT fails to build with recent `gdk-pixbuf` due to deprecated GTK APIs being treated as errors, so I also had to relax `-Werror` for deprecated declarations.

After making these changes, I was able to successfully build `swt` and then `tuxguitar` for x86_64-linux.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/474730
base-commit: c9cdb7e2a60e50bb1753db1ca54ba40d48db69e0
