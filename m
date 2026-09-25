From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/35] python3Packages.kuzu: fix homepage
Date: Fri, 25 Sep 2026 22:02:39 +0000
Message-ID: <566979.patch.4d99284ee5be@nixpkgs.nixlore.dev>
In-Reply-To: <566979@nixpkgs.nixlore.dev>
References: <566979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566979/commits/4d99284ee5be95cb2e1d93e60da833c001853649
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kuzu/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/kuzu/default.nix b/pkgs/development/python-modules/kuzu/default.nix
index 106e14d3313d..4f787daea054 100644
--- a/pkgs/development/python-modules/kuzu/default.nix
+++ b/pkgs/development/python-modules/kuzu/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python bindings for Kuzu, an embeddable property graph database management system";
-    homepage = "https://kuzudb.com/";
+    homepage = "https://github.com/kuzudb/kuzu";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sdht0 ];
   };
