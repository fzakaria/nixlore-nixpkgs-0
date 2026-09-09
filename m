From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetty: 12.1.12 -> 12.1.13
Date: Wed, 09 Sep 2026 11:30:40 +0000
Message-ID: <561569.patch.776e9abf1182@nixpkgs.nixlore.dev>
In-Reply-To: <561569@nixpkgs.nixlore.dev>
References: <561569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561569/commits/776e9abf118213889b16ef582511bd90bc95a49f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jetty/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/je/jetty/default.nix b/pkgs/by-name/je/jetty/default.nix
index d02df37fd9d5..3b215c216d24 100644
--- a/pkgs/by-name/je/jetty/default.nix
+++ b/pkgs/by-name/je/jetty/default.nix
@@ -52,7 +52,7 @@ let
 in
 {
   jetty_12 = generic {
-    version = "12.1.12";
-    hash = "sha256-7sBxMaaCvL+7BBEjKTKnIZa1jxh0EoYpYq8Hreu3d7w=";
+    version = "12.1.13";
+    hash = "sha256-FBeQSRGNSStrkfUtDw19JvJq90esje/npB/dChu6t3U=";
   };
 }
