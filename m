From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [backport release-25.11] github/labeler: backport changes to labeler-no-sync
Date: Thu, 22 Jan 2026 04:32:01 +0000
Message-ID: <482540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482540
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of commits touching `.github/labeler-no-sync.yml`, to enable future automatic backports.

- https://github.com/NixOS/nixpkgs/pull/464873
- https://github.com/NixOS/nixpkgs/pull/472196
- https://github.com/NixOS/nixpkgs/pull/472781
- https://github.com/NixOS/nixpkgs/pull/482510

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/482540
base-commit: 659d897db1773346f726e21318f2e85f1ab215fc
