From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nampa: 1.0-unstable-2024-12-18 -> 1.0
Date: Sun, 31 Aug 2025 12:23:56 +0000
Message-ID: <438879.patch.df4a42e34f8e@nixpkgs.nixlore.dev>
In-Reply-To: <438879@nixpkgs.nixlore.dev>
References: <438879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438879/commits/df4a42e34f8ebd35c8d1b70fc89b8dc40c8047be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nampa/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nampa/default.nix b/pkgs/development/python-modules/nampa/default.nix
index 3b810808eb09..52d89c1f66d2 100644
--- a/pkgs/development/python-modules/nampa/default.nix
+++ b/pkgs/development/python-modules/nampa/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "nampa";
-  version = "1.0-unstable-2024-12-18";
+  version = "1.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
