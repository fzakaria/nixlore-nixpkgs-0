From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ibm-plex: use installFonts hook
Date: Thu, 23 Apr 2026 13:34:43 +0000
Message-ID: <512780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512780
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous iteration of the package only installed the OTF files, and was not explicit about whether they were hinted, unhinted, or split.

This new version emits all the supported font types, as well as explicitly removes hinted, unhinted, and split files, as they have colliding names. `installFonts` helpfully errors out when colliding names are detected.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/512780
base-commit: c7d8e00b1a6b905113c51bf1aba32f847ef5a097
