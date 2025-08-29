From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yarg: 0.1.9-unstable-2022-02-06 -> 0.1.10
Date: Fri, 29 Aug 2025 08:54:47 +0000
Message-ID: <438176.patch.0630e36a7ff8@nixpkgs.nixlore.dev>
In-Reply-To: <438176@nixpkgs.nixlore.dev>
References: <438176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438176/commits/0630e36a7ff8a1c092ec5e24d33d1ae935272dbf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yarg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/yarg/default.nix b/pkgs/development/python-modules/yarg/default.nix
index e2a088c875b1..4a27c575db21 100644
--- a/pkgs/development/python-modules/yarg/default.nix
+++ b/pkgs/development/python-modules/yarg/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage {
   pname = "yarg";
-  version = "0.1.9-unstable-2022-02-06";
+  version = "0.1.10";
   pyproject = true;
 
   src = fetchFromGitHub {
