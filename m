From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop rps
Date: Wed, 21 Oct 2026 23:53:21 +0000
Message-ID: <577118.patch.92e47e0a5e29@nixpkgs.nixlore.dev>
In-Reply-To: <577118@nixpkgs.nixlore.dev>
References: <577118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577118/commits/92e47e0a5e29775083ccee73463159198d35888a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2019, see https://github.com/NixOS/nixpkgs/issues/576595

Assisted-by: Claude Code (claude-opus-5-5)
---
 maintainers/maintainer-list.nix         | 6 ------
 pkgs/by-name/pd/pdfsandwich/package.nix | 2 +-
 pkgs/by-name/st/statserial/package.nix  | 2 +-
 pkgs/by-name/ta/tamsyn/package.nix      | 2 +-
 4 files changed, 3 insertions(+), 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8b53c3f251ec..dd033ed4a575 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25639,12 +25639,6 @@
     githubId = 1728853;
     name = "Adam Washington";
   };
-  rps = {
-    email = "robbpseaton@gmail.com";
-    github = "robertseaton";
-    githubId = 221121;
-    name = "Robert P. Seaton";
-  };
   rraval = {
     email = "ronuk.raval@gmail.com";
     github = "rraval";
diff --git a/pkgs/by-name/pd/pdfsandwich/package.nix b/pkgs/by-name/pd/pdfsandwich/package.nix
index be223a5dc20f..4a65954b87cc 100644
--- a/pkgs/by-name/pd/pdfsandwich/package.nix
+++ b/pkgs/by-name/pd/pdfsandwich/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation {
     description = "OCR tool for scanned PDFs";
     homepage = "http://www.tobias-elze.de/pdfsandwich/";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.rps ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "pdfsandwich";
   };
diff --git a/pkgs/by-name/st/statserial/package.nix b/pkgs/by-name/st/statserial/package.nix
index b8899b58484c..670effd32324 100644
--- a/pkgs/by-name/st/statserial/package.nix
+++ b/pkgs/by-name/st/statserial/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ rps ];
+    maintainers = [ ];
     mainProgram = "statserial";
   };
 })
diff --git a/pkgs/by-name/ta/tamsyn/package.nix b/pkgs/by-name/ta/tamsyn/package.nix
index a857176ee1a8..8194f7806171 100644
--- a/pkgs/by-name/ta/tamsyn/package.nix
+++ b/pkgs/by-name/ta/tamsyn/package.nix
@@ -55,6 +55,6 @@ stdenv.mkDerivation {
     homepage = "http://www.fial.com/~scott/tamsyn-font/";
     downloadPage = "http://www.fial.com/~scott/tamsyn-font/download";
     license = lib.licenses.free;
-    maintainers = [ lib.maintainers.rps ];
+    maintainers = [ ];
   };
 }
