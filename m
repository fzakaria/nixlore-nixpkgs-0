From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/28] R: specify meta.identifiers.cpeParts
Date: Wed, 30 Sep 2026 15:15:22 +0000
Message-ID: <568700.patch.9a8a3e5dd3f1@nixpkgs.nixlore.dev>
In-Reply-To: <568700@nixpkgs.nixlore.dev>
References: <568700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568700/commits/9a8a3e5dd3f147109720cc99f5eb836a94017794
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/r/R/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/r/R/package.nix b/pkgs/by-name/r/R/package.nix
index bf4ae229af48..33845d371f7a 100644
--- a/pkgs/by-name/r/R/package.nix
+++ b/pkgs/by-name/r/R/package.nix
@@ -245,5 +245,12 @@ stdenv.mkDerivation (finalAttrs: {
 
     maintainers = with lib.maintainers; [ jbedo ];
     teams = [ lib.teams.sage ];
+
+    identifiers.cpeParts = {
+      vendor = "r_project";
+      product = "r";
+      version = finalAttrs.version;
+      update = "*";
+    };
   };
 })
