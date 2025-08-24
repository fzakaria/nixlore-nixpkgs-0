From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xkeysnail: 0.4 -> HEAD
Date: Sun, 24 Aug 2025 22:53:01 +0000
Message-ID: <436599.patch.b641fc81457c@nixpkgs.nixlore.dev>
In-Reply-To: <436599@nixpkgs.nixlore.dev>
References: <436599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436599/commits/b641fc81457caca0e8c70360b37e9a94319d6bce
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
