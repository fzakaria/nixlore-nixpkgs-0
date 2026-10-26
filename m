From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.selectolax: 1.0.0 -> 1.0.2
Date: Mon, 26 Oct 2026 18:26:42 +0000
Message-ID: <579332.patch.159e7345cbab@nixpkgs.nixlore.dev>
In-Reply-To: <579332@nixpkgs.nixlore.dev>
References: <579332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579332/commits/159e7345cbabbb4fb0411e4af396fa924772ef7b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/selectolax/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/selectolax/default.nix b/pkgs/development/python-modules/selectolax/default.nix
index 6d7ffc0c091e..5d3d3f8f9cec 100644
--- a/pkgs/development/python-modules/selectolax/default.nix
+++ b/pkgs/development/python-modules/selectolax/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "selectolax";
-  version = "1.0.0";
+  version = "1.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rushter";
     repo = "selectolax";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VIlPjfH5shtxwZcw7JsMsNSxLibYmeHAUyy5AZPqYx8=";
+    hash = "sha256-qhIpnZR+/dC4F9NPale7dqIcRMXuE2C/xGJktD5nFeI=";
   };
 
   patches = [
