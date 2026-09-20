From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsystemtap: 5.5 -> 5.6
Date: Sun, 20 Sep 2026 00:32:53 +0000
Message-ID: <565087.patch.fb3b219173ff@nixpkgs.nixlore.dev>
In-Reply-To: <565087@nixpkgs.nixlore.dev>
References: <565087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565087/commits/fb3b219173ffdab484e36fdfb7d9914f03923f46
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsystemtap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libsystemtap/package.nix b/pkgs/by-name/li/libsystemtap/package.nix
index 21be558c3915..5ae1599cbe4c 100644
--- a/pkgs/by-name/li/libsystemtap/package.nix
+++ b/pkgs/by-name/li/libsystemtap/package.nix
@@ -9,12 +9,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libsystemtap";
-  version = "5.5";
+  version = "5.6";
 
   src = fetchgit {
     url = "git://sourceware.org/git/systemtap.git";
     rev = "release-${finalAttrs.version}";
-    hash = "sha256-olN98hjIYZmQvI7Fn1v5ZwRl7yaCAPRGr2g33oMq7VQ=";
+    hash = "sha256-4COcitD0EwfxRcXIfIFVvwgIsgCfOULvhyWl23z/mxg=";
   };
 
   dontBuild = true;
