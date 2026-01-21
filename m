From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] ci: auto add '8.has: package (new)' and '8.has: package (update)' labels
Date: Wed, 21 Jan 2026 23:52:41 +0000
Message-ID: <482478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482478
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fixes some issues i encountered in my fork
- [x] no maintainer map for forks: https://github.com/qweered/nixpkgs/actions/runs/21228401061/job/61081619397?pr=2
- [x] no teams: https://github.com/qweered/nixpkgs/actions/runs/21228563569/job/61082119591?pr=2
- [x] no token fallback: https://github.com/qweered/nixpkgs/actions/runs/21228890775/job/61083218153?pr=2

Tested:
- [x] New package tested in https://github.com/qweered/nixpkgs/pull/2
- [x] Package update tested in https://github.com/qweered/nixpkgs/pull/3
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/482478
base-commit: 07209e91b98e85f4cc0c58e210217cc32c085750
