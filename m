From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyspinel: unstable-2021-08-19 -> 1.0.3
Date: Sun, 31 Aug 2025 07:09:46 +0000
Message-ID: <438824.patch.0cfeff961841@nixpkgs.nixlore.dev>
In-Reply-To: <438824@nixpkgs.nixlore.dev>
References: <438824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438824/commits/0cfeff96184173b7140df2a299b3ece60367d42d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyspinel/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyspinel/default.nix b/pkgs/development/python-modules/pyspinel/default.nix
index 1c6de8c5b3c3..340b78cf3683 100644
--- a/pkgs/development/python-modules/pyspinel/default.nix
+++ b/pkgs/development/python-modules/pyspinel/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage {
   pname = "pyspinel";
-  version = "unstable-2021-08-19";
+  version = "1.0.3";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
