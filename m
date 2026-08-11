From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crewai: 1.15.10 -> 1.15.14
Date: Tue, 11 Aug 2026 01:05:22 +0000
Message-ID: <551324.patch.962f04f15a9e@nixpkgs.nixlore.dev>
In-Reply-To: <551324@nixpkgs.nixlore.dev>
References: <551324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551324/commits/962f04f15a9e111101649c6a7f0d32f319f200fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crewai/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/crewai/default.nix b/pkgs/development/python-modules/crewai/default.nix
index 7e500de2cb1c..bc1f12e3d744 100644
--- a/pkgs/development/python-modules/crewai/default.nix
+++ b/pkgs/development/python-modules/crewai/default.nix
@@ -59,7 +59,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "crewai";
-  version = "1.15.10";
+  version = "1.15.14";
   pyproject = true;
   __structuredAttrs = true;
 
