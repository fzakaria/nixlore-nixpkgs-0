From: "GGG" <github@ggg.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pythonPackages.ts1-signatures: drop GGG as maintainer
Date: Sun, 05 Apr 2026 20:25:16 +0000
Message-ID: <507056.patch.c26164f5b46d@nixpkgs.nixlore.dev>
In-Reply-To: <507056@nixpkgs.nixlore.dev>
References: <507056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507056/commits/c26164f5b46d053ddaa8f30d889327954bd80c41
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ts1-signatures/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ts1-signatures/default.nix b/pkgs/development/python-modules/ts1-signatures/default.nix
index d0c7b15fa94e..fca8f786323b 100644
--- a/pkgs/development/python-modules/ts1-signatures/default.nix
+++ b/pkgs/development/python-modules/ts1-signatures/default.nix
@@ -36,6 +36,6 @@ buildPythonPackage {
     description = "TLS and HTTP signature and fingerprint library";
     homepage = "https://github.com/yifeikong/th1";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ggg ];
+    maintainers = [ ];
   };
 }
