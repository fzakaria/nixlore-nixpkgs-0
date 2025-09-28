From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers/README: mention GitHub team creation
Date: Sun, 28 Sep 2025 19:02:27 +0000
Message-ID: <446969.patch.65bcea47b7b0@nixpkgs.nixlore.dev>
In-Reply-To: <446969@nixpkgs.nixlore.dev>
References: <446969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446969/commits/65bcea47b7b04709bdd8ff90df5e919faa06a837
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We recently introduced a mostly-self-service onboarding workflow for new
GitHub teams, which is as simple as creating the team with the right
parent team.
---
 maintainers/README.md | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/README.md b/maintainers/README.md
index 1019c4084224..c6276a606f21 100644
--- a/maintainers/README.md
+++ b/maintainers/README.md
@@ -157,6 +157,12 @@ If the team lists no specific membership policy, feel free to merge changes to t
 
 *Important:* If a team says it is a closed group, do not merge additions to the team without an approval by at least one existing member.
 
+A corresponding GitHub team can be created by any org member.
+When creating the team it should be created with the `nixpkgs-maintainers` team as parent.
+Once approved, the team will have the right privileges to be pinged and requested for review in Nixpkgs.
+
+> [!TIP]
+> The team name should be as short as possible; because it is nested under the maintainers group, no -maintainers suffix is needed.
 
 # Maintainer scripts
 
