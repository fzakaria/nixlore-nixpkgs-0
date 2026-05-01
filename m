From: "stealthybox" <stealthybox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] [25.11] fluxcd: 2.7.5 -> 2.8.6
Date: Fri, 01 May 2026 23:02:51 +0000
Message-ID: <515651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515651
X-GitHub-Login: stealthybox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #514702 to `release-25.11`.
The automated backport failed due to conflicts (release branch has fluxcd 2.7.5, not 2.8.5).

We also bump go to buildGo126Module to meet the new build requirements on this release branch.

~Pre-req to #515072~ (fluxcd-operator-mcp maintainer backport).
edit:  this PR now contains #515072

Release: https://github.com/fluxcd/flux2/releases/tag/v2.8.6

---
GitHub: https://github.com/NixOS/nixpkgs/pull/515651
base-commit: 80523a86f2fb169868476088c828ca84c6f00e33
