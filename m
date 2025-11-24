From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redli: 0.15.0 -> 0.16.0
Date: Mon, 24 Nov 2025 09:39:33 +0000
Message-ID: <464509.patch.55dad7dfcc28@nixpkgs.nixlore.dev>
In-Reply-To: <464509@nixpkgs.nixlore.dev>
References: <464509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464509/commits/55dad7dfcc28f9afdc82a4a97255ab42df601643
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/redli/package.nix b/pkgs/by-name/re/redli/package.nix
index 6f30315f1f41..46dd0a33c245 100644
--- a/pkgs/by-name/re/redli/package.nix
+++ b/pkgs/by-name/re/redli/package.nix
@@ -1,18 +1,18 @@
 {
   lib,
   fetchFromGitHub,
-  buildGo124Module,
+  buildGoModule,
 }:
 
-buildGo124Module rec {
+buildGoModule rec {
   pname = "redli";
-  version = "0.15.0";
+  version = "0.16.0";
 
   src = fetchFromGitHub {
     owner = "IBM-Cloud";
     repo = "redli";
     tag = "v${version}";
-    hash = "sha256-/D+kE45PN0rWYvBBm4oxjPWgS8kN/LNf76OTC5rBt1g=";
+    hash = "sha256-pEEfJWDwMBkx2Ff9pHuvO6N8FvEe93pOI3EO40sNV+8=";
   };
 
   vendorHash = "sha256-30a/cZNkXsR0+fv74mfFZnvsylqJDRU72t/cwJur1dU=";
