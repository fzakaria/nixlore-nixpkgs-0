From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xkeysnail: 0.4 -> HEAD
Date: Fri, 05 Sep 2025 07:42:56 +0000
Message-ID: <440349.patch.7be736ea902a@nixpkgs.nixlore.dev>
In-Reply-To: <440349@nixpkgs.nixlore.dev>
References: <440349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440349/commits/7be736ea902a162a2f869b9443dff1e461dbb440
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xk/xkeysnail/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xk/xkeysnail/package.nix b/pkgs/by-name/xk/xkeysnail/package.nix
index c9c50863f34c..f4f1d334190b 100644
--- a/pkgs/by-name/xk/xkeysnail/package.nix
+++ b/pkgs/by-name/xk/xkeysnail/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication {
   pname = "xkeysnail";
-  version = "0.4";
+  version = "HEAD";
   pyproject = true;
 
   src = fetchFromGitHub {
