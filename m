From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bqn386: 0-unstable-2022-05-16 -> 0-unstable-2025-03-23
Date: Thu, 25 Dec 2025 00:54:56 +0000
Message-ID: <473970.patch.914756168363@nixpkgs.nixlore.dev>
In-Reply-To: <473970@nixpkgs.nixlore.dev>
References: <473970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473970/commits/914756168363f957a270c21c8858132a99202650
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bq/bqn386/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bq/bqn386/package.nix b/pkgs/by-name/bq/bqn386/package.nix
index cb7f6cf880ab..7e365923a755 100644
--- a/pkgs/by-name/bq/bqn386/package.nix
+++ b/pkgs/by-name/bq/bqn386/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "bqn386";
-  version = "0-unstable-2022-05-16";
+  version = "0-unstable-2025-03-23";
 
   src = fetchFromGitHub {
     owner = "dzaima";
     repo = "BQN386";
-    rev = "81e18d1eb8cb6b66df9e311b3b63ec086d910d18";
-    hash = "sha256-f0MbrxdkEiOqod41U07BvdDFDbFCqJuGyDIcx2Y24D0=";
+    rev = "4d8b9f668ba76a15ca9cd44d9bfedaf95a4c0d96";
+    hash = "sha256-7GW4W08d5sB9EIlPPTol29nWA64pPF+8PvrugrRkXtA=";
   };
 
   outputs = [
