From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers/README: use important blockquote
Date: Sun, 28 Sep 2025 19:02:28 +0000
Message-ID: <446969.patch.b1bd3ce94dc7@nixpkgs.nixlore.dev>
In-Reply-To: <446969@nixpkgs.nixlore.dev>
References: <446969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446969/commits/b1bd3ce94dc7f51a709a308085be2c74fd09dfee
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/README.md | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/maintainers/README.md b/maintainers/README.md
index c6276a606f21..2cc71698939f 100644
--- a/maintainers/README.md
+++ b/maintainers/README.md
@@ -155,7 +155,8 @@ When reviewing changes to a team, read the team's scope and the context around t
 In any case, request reviews from the existing team members.
 If the team lists no specific membership policy, feel free to merge changes to the team after giving the existing members a few days to respond.
 
-*Important:* If a team says it is a closed group, do not merge additions to the team without an approval by at least one existing member.
+> [!IMPORTANT]
+> If a team says it is a closed group, do not merge additions to the team without an approval by at least one existing member.
 
 A corresponding GitHub team can be created by any org member.
 When creating the team it should be created with the `nixpkgs-maintainers` team as parent.
