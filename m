From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parla: 0.10.2 -> 0.10.6
Date: Sun, 01 Nov 2026 04:16:17 +0000
Message-ID: <581643.patch.3a467b855010@nixpkgs.nixlore.dev>
In-Reply-To: <581643@nixpkgs.nixlore.dev>
References: <581643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581643/commits/3a467b855010920318af0bc1b6def0d5ada34778
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parla/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/parla/package.nix b/pkgs/by-name/pa/parla/package.nix
index 616b0d8be707..39d63c8c37ba 100644
--- a/pkgs/by-name/pa/parla/package.nix
+++ b/pkgs/by-name/pa/parla/package.nix
@@ -20,7 +20,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "parla";
-  version = "0.10.2";
+  version = "0.10.6";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "trufae";
     repo = "parla";
     tag = finalAttrs.version;
-    hash = "sha256-UqKo++yqXwT+W8ljwJs2cwJ/EeHsxlo6xbzcFwfW7t0=";
+    hash = "sha256-g72pZR6XTOUq4csXvcCeEOE7X+tz6gq1f0/SQOO2/fs=";
   };
 
   nativeBuildInputs = [
