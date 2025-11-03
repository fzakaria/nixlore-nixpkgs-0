From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Extensions to the merge bot: Backports and Committer Approvals
Date: Mon, 03 Nov 2025 07:35:53 +0000
Message-ID: <458014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458014
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have recently merged two additions to the Nixpkgs Merge Bot. Maintainers can now merge:
- Backports created via Label. Implemented in https://github.com/NixOS/nixpkgs/pull/451324.
- PRs approved by a committer. Implemented in https://github.com/NixOS/nixpkgs/pull/451362

All the usual restrictions continue to apply: The touched packages must be in by-name, the user must be a maintainer of all these packages.

The merge bot had been moved into Nixpkgs itself earlier (https://github.com/NixOS/nixpkgs/pull/451168). It is now documented in the [CI readme](https://github.com/NixOS/nixpkgs/blob/master/ci/README.md#nixpkgs-merge-bot).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/458014
