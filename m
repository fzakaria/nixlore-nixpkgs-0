From: "Pascal Wittmann" <pascal.wittmann@red6-es.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syngery: migrate to pcre2
Date: Wed, 17 Jun 2026 11:25:01 +0000
Message-ID: <532627.patch.323817356da0@nixpkgs.nixlore.dev>
In-Reply-To: <532627@nixpkgs.nixlore.dev>
References: <532627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532627/commits/323817356da05a987aa7cbb3892a0278809aeffc
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/synergy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sy/synergy/package.nix b/pkgs/by-name/sy/synergy/package.nix
index 4d7917d4f9f3..7f632ce184f0 100644
--- a/pkgs/by-name/sy/synergy/package.nix
+++ b/pkgs/by-name/sy/synergy/package.nix
@@ -6,7 +6,7 @@
 
   cmake,
   openssl,
-  pcre,
+  pcre2,
   util-linux,
   libselinux,
   libsepol,
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libsForQt5.qttools # Used for translations even when not building the GUI
     openssl
-    pcre
+    pcre2
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     util-linux
