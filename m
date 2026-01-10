From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] teams/ngi: handle team with external membership
Date: Sat, 10 Jan 2026 21:34:39 +0000
Message-ID: <478830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478830
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The @NixOS/nixpkgs-core team has recently reviewed Nixpkgs teams, and decided that teams should be organized internally around specific topics of maintenance, rather than having membership gated by external criteria. This means having maintainer responsibility and authority decided by consensus of existing maintainers and team members in an area of interest, rather than being granted or revoked based on employment, membership in an external organization, or role in another FOSS project. The reasoning is given in the full statement at https://github.com/NixOS/org/issues/220#issuecomment-3678147410.

We are now triaging teams to make sure they’re in line with this model and working with their members to find the best way forward for each case. This is being tracked at #478780.

@eljamm @ethancedwards8 @fricklerhandwerk @OPNA2608 @Prince213 @wegank 

This team was flagged as apparently having external membership criteria. By default, we’ll merge this to drop the team after a week if we don’t hear back from you, but we’re also happy to implement alternatives, e.g.:

- Redistribute members to maintainer lists of individual packages per their request.
- Reorganize or merge the team into one or more teams relating to specific areas of maintenance interest with open membership criteria.
- Clarify that the team is dedicated to maintenance of software maintained upstream by a certain organization, but is open to all contributors. For example, `lib.teams.jetbrains` and `lib.teams.qt-kde` handle maintenance of JetBrains IDEs and KDE software, but have no expectation that members are affiliated with those organizations, even though some may be.

---

**Could you clarify the relation of this team to the Nix@NGI effort?** In particular, we’re not clear on whether this team is dedicated to maintaining software that has some relationship with NGI upstream, or whether membership is restricted to participants in Nix@NGI. If the former, then we can just clarify that in the description, although as this team is listed on many diverse packages, it may be worth splitting up into individual topic‐focused teams even in that case.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/478830
base-commit: 0cfc14a4e30d1b6e66cf5fa3a0175478e058832b
