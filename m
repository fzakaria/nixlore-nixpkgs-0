From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: 0-unstable-2026-01-17 -> 0-unstable-2026-01-24
Date: Sat, 24 Jan 2026 09:50:07 +0000
Message-ID: <483306.patch.d9e0eb103d7c@nixpkgs.nixlore.dev>
In-Reply-To: <483306@nixpkgs.nixlore.dev>
References: <483306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483306/commits/d9e0eb103d7c23ea58cbe4c8b8c1f6de2b76681a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index c65edb9aa8c0..8d08bdd95a7b 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -9,12 +9,12 @@
 }:
 let
   pname = "models-dev";
-  version = "0-unstable-2026-01-17";
+  version = "0-unstable-2026-01-24";
   src = fetchFromGitHub {
     owner = "anomalyco";
     repo = "models.dev";
-    rev = "971e8734ae3ae7220afc4cfc8320c717107bc9ba";
-    hash = "sha256-kAbJKCRxcgORYa6+GTYPw1461+Bb8dYguexgokw4d1U=";
+    rev = "545bf83089a0d0bc4001b14c485270e10161cdd8";
+    hash = "sha256-iby02kRswqBqBP1pQS7vMMsRTY7VLiccdd7aoanOURw=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
