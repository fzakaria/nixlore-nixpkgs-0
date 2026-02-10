From: "aszenz" <aszenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [25.11] imagemagick: fix cross compile
Date: Tue, 10 Feb 2026 09:54:45 +0000
Message-ID: <489024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489024
X-GitHub-Login: aszenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #474586 to `release-25.11`.

Cherry-picked commits:
- 7a272715 phpPackages.imagick: fix cross compilation
- e7a4c6ce imagemagick: fix cross compile
- 624d0407 phpPackages.imagick: cleanup

---
GitHub: https://github.com/NixOS/nixpkgs/pull/489024
base-commit: d121d04fb060def7fc50cea08e25b64b03c93602
