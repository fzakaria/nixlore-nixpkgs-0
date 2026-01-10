From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] teams/cloudposse: drop inactive team
Date: Sat, 10 Jan 2026 19:27:03 +0000
Message-ID: <478790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478790
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The @NixOS/nixpkgs-core team has recently reviewed Nixpkgs teams, and decided that teams should be organized internally around specific topics of maintenance, rather than having membership gated by external criteria. This means having maintainer responsibility and authority decided by consensus of existing maintainers and team members in an area of interest, rather than being granted or revoked based on employment, membership in an external organization, or role in another FOSS project. The reasoning is given in the full statement at https://github.com/NixOS/org/issues/220#issuecomment-3678147410.

We are now triaging teams to make sure they’re in line with this model and working with their members to find the best way forward for each case. This is being tracked at #478780.

@dudymas 

This team was flagged as apparently having external membership criteria. Since all members are eligible for removal per our [inactive maintainer removal criteria](https://github.com/NixOS/nixpkgs/tree/master/maintainers#losing-maintainer-status), this PR drops the maintainers entries and the team. By default, we’ll merge this after a week if we don’t hear back from you.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/478790
base-commit: 84f771f192a379ba03ac23c016602c555835c44a
