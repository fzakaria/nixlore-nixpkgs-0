From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314Packages.pygount: relax dep on chardet
Date: Mon, 07 Sep 2026 23:12:18 +0000
Message-ID: <561078.patch.63bb5321bf36@nixpkgs.nixlore.dev>
In-Reply-To: <561078@nixpkgs.nixlore.dev>
References: <561078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561078/commits/63bb5321bf362a8247fc6314fac54601da88b200
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygount/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pygount/default.nix b/pkgs/development/python-modules/pygount/default.nix
index 92b7a8b62ee7..285857eff038 100644
--- a/pkgs/development/python-modules/pygount/default.nix
+++ b/pkgs/development/python-modules/pygount/default.nix
@@ -26,6 +26,10 @@ buildPythonPackage rec {
     hatchling
   ];
 
+  pythonRelaxDeps = [
+    "chardet"
+  ];
+
   dependencies = [
     chardet
     gitpython
