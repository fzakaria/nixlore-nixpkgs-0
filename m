From: "Maksym Balatsko" <mbalatsko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/46] python3Packages.pydateinfer: remove mbalatsko from maintainers
Date: Sat, 03 Jan 2026 17:46:48 +0000
Message-ID: <476658.patch.63c0fb8044ac@nixpkgs.nixlore.dev>
In-Reply-To: <476658@nixpkgs.nixlore.dev>
References: <476658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476658/commits/63c0fb8044ac26ddd6267cd910f1649221b431f8
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydateinfer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pydateinfer/default.nix b/pkgs/development/python-modules/pydateinfer/default.nix
index 565d1f1cbe21..0f4693829a7a 100644
--- a/pkgs/development/python-modules/pydateinfer/default.nix
+++ b/pkgs/development/python-modules/pydateinfer/default.nix
@@ -34,6 +34,6 @@ buildPythonPackage rec {
     description = "Infers date format from examples";
     homepage = "https://pypi.org/project/pydateinfer/";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ mbalatsko ];
+    maintainers = [ ];
   };
 }
