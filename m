From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.panel: clarify reason for disabled tests
Date: Thu, 12 Nov 2026 20:52:58 +0000
Message-ID: <587368.patch.c4e58985b70d@nixpkgs.nixlore.dev>
In-Reply-To: <587368@nixpkgs.nixlore.dev>
References: <587368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587368/commits/c4e58985b70dd12ff07fe1e6d3155bced1026689
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/panel/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/panel/default.nix b/pkgs/development/python-modules/panel/default.nix
index 3e344c9f0ede..f5c53cf3b6d6 100644
--- a/pkgs/development/python-modules/panel/default.nix
+++ b/pkgs/development/python-modules/panel/default.nix
@@ -62,7 +62,7 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "panel" ];
 
-  # infinite recursion in test dependencies (hvplot)
+  # No tests in wheel
   doCheck = false;
 
   meta = {
