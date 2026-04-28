From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rqlite: 9.4.5 -> 10.1.0
Date: Tue, 28 Apr 2026 02:40:08 +0000
Message-ID: <514292.patch.d5e0f2aa226c@nixpkgs.nixlore.dev>
In-Reply-To: <514292@nixpkgs.nixlore.dev>
References: <514292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514292/commits/d5e0f2aa226c8b8cc319bb35c947072b5e76ef95
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rq/rqlite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rq/rqlite/package.nix b/pkgs/by-name/rq/rqlite/package.nix
index 41eec3fff74f..0eead5d2ea19 100644
--- a/pkgs/by-name/rq/rqlite/package.nix
+++ b/pkgs/by-name/rq/rqlite/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "rqlite";
-  version = "9.4.5";
+  version = "10.1.0";
 
   src = fetchFromGitHub {
     owner = "rqlite";
     repo = "rqlite";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jvqmRmURAvo0bNrwgft95oHupRf8FJaB3XRgnU43wRo=";
+    hash = "sha256-l9mazTIw2+rwEdA+fmDZoNDdFmAHHPPc0zQsMsPibP0=";
   };
 
-  vendorHash = "sha256-PPmX/KbNO/LEwGlw8bziek4uDd5sgDo3+wNlBJm/qA4=";
+  vendorHash = "sha256-kgZKDymHZJ0fCDUTp6kKujQH7ZITVyPUgHo7q1O10RA=";
 
   subPackages = [
     "cmd/rqlite"
