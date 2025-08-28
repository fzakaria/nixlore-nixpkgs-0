From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hcs-utils: 2.1.0 -> 2.0
Date: Thu, 28 Aug 2025 18:00:38 +0000
Message-ID: <437983.patch.473a25f8df30@nixpkgs.nixlore.dev>
In-Reply-To: <437983@nixpkgs.nixlore.dev>
References: <437983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437983/commits/473a25f8df30ceb32719eea91274215fe8c2fdf6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hcs-utils/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/hcs-utils/default.nix b/pkgs/development/python-modules/hcs-utils/default.nix
index 70b0e4e776e1..5014f8709001 100644
--- a/pkgs/development/python-modules/hcs-utils/default.nix
+++ b/pkgs/development/python-modules/hcs-utils/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage {
   pname = "hcs-utils";
-  version = "2.1.0";
+  version = "2.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
