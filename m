From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-bring-api: 3.0.0-unstable-2024-02-03 -> 3.0.0
Date: Sun, 24 Aug 2025 14:57:55 +0000
Message-ID: <436496.patch.822bb80e7daa@nixpkgs.nixlore.dev>
In-Reply-To: <436496@nixpkgs.nixlore.dev>
References: <436496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436496/commits/822bb80e7daa2867b71a293f6b980750c1fb4085
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-bring-api/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-bring-api/default.nix b/pkgs/development/python-modules/python-bring-api/default.nix
index 5c42edbea208..87d0f860ade2 100644
--- a/pkgs/development/python-modules/python-bring-api/default.nix
+++ b/pkgs/development/python-modules/python-bring-api/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage {
   pname = "python-bring-api";
-  version = "3.0.0-unstable-2024-02-03";
+  version = "3.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
