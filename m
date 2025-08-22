From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.edlib: 1.3.9 -> 1.3.9.post1
Date: Fri, 22 Aug 2025 06:56:55 +0000
Message-ID: <435797.patch.b965d3dfee1f@nixpkgs.nixlore.dev>
In-Reply-To: <435797@nixpkgs.nixlore.dev>
References: <435797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435797/commits/b965d3dfee1f9c565b51214218b2decbfd6d48d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/edlib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/edlib/default.nix b/pkgs/development/python-modules/edlib/default.nix
index 5a16cd6e023f..82a7886b1377 100644
--- a/pkgs/development/python-modules/edlib/default.nix
+++ b/pkgs/development/python-modules/edlib/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage {
   inherit (edlib) pname src meta;
-  version = "1.3.9";
+  version = "1.3.9.post1";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
