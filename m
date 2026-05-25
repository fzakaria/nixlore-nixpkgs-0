From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] lib.attrsets.getAttrFromPath: beta reduce
Date: Mon, 25 May 2026 03:59:24 +0000
Message-ID: <523872.patch.411e96cfa251@nixpkgs.nixlore.dev>
In-Reply-To: <523872@nixpkgs.nixlore.dev>
References: <523872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523872/commits/411e96cfa2518135fd9efb2df37cc2f21c5ca70b
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index e9a4fdeb1dce..547384335b73 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -332,8 +332,8 @@ rec {
     :::
   */
   getAttrFromPath =
-    attrPath: set:
-    attrByPath attrPath (abort ("cannot find attribute '" + concatStringsSep "." attrPath + "'")) set;
+    attrPath:
+    attrByPath attrPath (abort ("cannot find attribute '" + concatStringsSep "." attrPath + "'"));
 
   /**
     Map each attribute in the given set and merge them into a new attribute set.
