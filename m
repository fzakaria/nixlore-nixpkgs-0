From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.contextlib2: 21.6.0-unstable-2024-05-23 -> 21.6.0
Date: Tue, 26 Aug 2025 19:43:33 +0000
Message-ID: <437242.patch.f644e6aaccbd@nixpkgs.nixlore.dev>
In-Reply-To: <437242@nixpkgs.nixlore.dev>
References: <437242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437242/commits/f644e6aaccbdaf77987f51c9d222c47542183ac6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/contextlib2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/contextlib2/default.nix b/pkgs/development/python-modules/contextlib2/default.nix
index 01edc594a594..b87615d1c253 100644
--- a/pkgs/development/python-modules/contextlib2/default.nix
+++ b/pkgs/development/python-modules/contextlib2/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage {
   pname = "contextlib2";
-  version = "21.6.0-unstable-2024-05-23";
+  version = "21.6.0";
   pyproject = true;
 
   disabled = pythonOlder "3.6";
