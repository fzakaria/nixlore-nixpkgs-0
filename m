From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onionshare: 2.7 -> 2.7.1
Date: Fri, 06 Nov 2026 20:24:48 +0000
Message-ID: <584146.patch.40635f5621bd@nixpkgs.nixlore.dev>
In-Reply-To: <584146@nixpkgs.nixlore.dev>
References: <584146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584146/commits/40635f5621bdf06f2e53b485e12ee04a90a5d199
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onionshare/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/on/onionshare/package.nix b/pkgs/by-name/on/onionshare/package.nix
index 06e42d0ae265..af164b090ab3 100644
--- a/pkgs/by-name/on/onionshare/package.nix
+++ b/pkgs/by-name/on/onionshare/package.nix
@@ -19,14 +19,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "onionshare-cli";
-  version = "2.7";
+  version = "2.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "onionshare";
     repo = "onionshare";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-C7JX6/9j7XmcAZ2Nhq0+Sw/k3b2Fd7ax73Oo63Dcvb0=";
+    hash = "sha256-TCPn6oTRITMuqB2qMTChIKSm+vm7nPn0NleFK97vLko=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/cli";
