From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [Backport release-25.11] Allow meta.problems while preventing internal use of certain kinds
Date: Fri, 26 Jun 2026 23:45:02 +0000
Message-ID: <535860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535860
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backported only the CI-touching aspects of #533376, as `meta.problems` itself does not exist on 25.11.

Very much untested and in need of review, but it's late here and I'm heading for bed.
Can be merged, but only if you're confident and/or available to revert.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/535860
base-commit: 3cac626ec5e3703e835f227687e88aa9e2f25701
