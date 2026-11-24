From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] README: restore contributor badge
Date: Tue, 24 Nov 2026 05:41:29 +0000
Message-ID: <592429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592429
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This restores the contributor count badge with some limitations

Previously it was 14K but now it shows as 11028 exact count.

- we used to show anonymous count (people without github accounts) which github doesn't expose anywhere
- display will be exact count the github sidebar reports, not possible to format it without overengineering it

Other option is to have a github workflow which commits a `badge.json` in a `badge` github branch which we show in the readme using similar json endpoint of shields.io, and generate it using `git shortlog -s HEAD | wc -l`. Which I can do if we need to keep the 14K.

Related:

- https://github.com/NixOS/nixpkgs/pull/590043
- https://github.com/NixOS/nixpkgs/issues/589589
- https://github.com/badges/shields/issues/12186
- https://github.com/orgs/community/discussions/50146
- https://github.com/orgs/community/discussions/45433

---
GitHub: https://github.com/NixOS/nixpkgs/pull/592429
base-commit: 67cfb889b4fc8ae425d2086721ec70c5a6334a23
