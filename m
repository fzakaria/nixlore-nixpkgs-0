From: "Kimmo Suominen" <kimmo@suominen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reposurgeon: add suominen to maintainers
Date: Wed, 04 Nov 2026 07:35:45 +0000
Message-ID: <583031.patch.4041fc60c418@nixpkgs.nixlore.dev>
In-Reply-To: <583031@nixpkgs.nixlore.dev>
References: <583031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583031/commits/4041fc60c41810e188781c50c8323c490313e6f5
X-GitHub-Login: suominen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reposurgeon/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/reposurgeon/package.nix b/pkgs/by-name/re/reposurgeon/package.nix
index 4d4533d640be..3a79f93107d6 100644
--- a/pkgs/by-name/re/reposurgeon/package.nix
+++ b/pkgs/by-name/re/reposurgeon/package.nix
@@ -45,7 +45,10 @@ buildGoModule (finalAttrs: {
     description = "Tool for editing version-control repository history";
     license = lib.licenses.bsd3;
     homepage = "http://www.catb.org/esr/reposurgeon/";
-    maintainers = with lib.maintainers; [ dfoxfranke ];
+    maintainers = with lib.maintainers; [
+      dfoxfranke
+      suominen
+    ];
     platforms = lib.platforms.all;
   };
 })
