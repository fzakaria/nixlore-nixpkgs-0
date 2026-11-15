From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.serializable: 1.3.2 -> 1.7.0
Date: Sun, 15 Nov 2026 02:40:52 +0000
Message-ID: <588448.patch.282a4151e309@nixpkgs.nixlore.dev>
In-Reply-To: <588448@nixpkgs.nixlore.dev>
References: <588448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588448/commits/282a4151e309b2941535a954c1cc1d135e77eb2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/serializable/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/serializable/default.nix b/pkgs/development/python-modules/serializable/default.nix
index 9adab536c52c..44dd00a3d0ea 100644
--- a/pkgs/development/python-modules/serializable/default.nix
+++ b/pkgs/development/python-modules/serializable/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage {
   pname = "serializable";
-  version = "1.3.2";
+  version = "1.7.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
