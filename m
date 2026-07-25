From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lemminx: remove unused pcre dependency
Date: Sat, 25 Jul 2026 21:33:50 +0000
Message-ID: <545764.patch.c6770640fbbf@nixpkgs.nixlore.dev>
In-Reply-To: <545764@nixpkgs.nixlore.dev>
References: <545764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545764/commits/c6770640fbbf804b7599c3738996cb9676536916
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lemminx/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/le/lemminx/package.nix b/pkgs/by-name/le/lemminx/package.nix
index 67ad0ae8c033..8a543c539aa2 100644
--- a/pkgs/by-name/le/lemminx/package.nix
+++ b/pkgs/by-name/le/lemminx/package.nix
@@ -7,7 +7,6 @@
   maven,
   writeShellApplication,
   curl,
-  pcre,
   common-updater-scripts,
   jq,
   gnused,
@@ -93,7 +92,6 @@ maven.buildMavenPackage rec {
         name = "update-${pname}";
         runtimeInputs = [
           curl
-          pcre
           common-updater-scripts
           jq
           gnused
