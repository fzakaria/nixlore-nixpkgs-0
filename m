From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] python3Packages.environ-config: fix license
Date: Sat, 05 Sep 2026 00:16:40 +0000
Message-ID: <560052.patch.93e3d6ef55b5@nixpkgs.nixlore.dev>
In-Reply-To: <560052@nixpkgs.nixlore.dev>
References: <560052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560052/commits/93e3d6ef55b52e77185406350c2592fe0c217c89
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/environ-config/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/environ-config/default.nix b/pkgs/development/python-modules/environ-config/default.nix
index ff5975aba463..d88af3f3775c 100644
--- a/pkgs/development/python-modules/environ-config/default.nix
+++ b/pkgs/development/python-modules/environ-config/default.nix
@@ -44,7 +44,7 @@ buildPythonPackage rec {
     description = "Python Application Configuration With Environment Variables";
     homepage = "https://github.com/hynek/environ-config";
     changelog = "https://github.com/hynek/environ-config/releases/tag/${version}";
-    license = lib.licenses.apsl20;
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ lykos153 ];
   };
 }
