From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ettercap: 0.8.5.1 -> 0.8.5.2
Date: Sat, 21 Nov 2026 04:37:46 +0000
Message-ID: <591149.patch.88ca7e1eeabf@nixpkgs.nixlore.dev>
In-Reply-To: <591149@nixpkgs.nixlore.dev>
References: <591149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591149/commits/88ca7e1eeabf5cf9f2d95a2ad99352bd5ee2aa83
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/ettercap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/et/ettercap/package.nix b/pkgs/by-name/et/ettercap/package.nix
index 68ee5564f59c..8cd774a7a199 100644
--- a/pkgs/by-name/et/ettercap/package.nix
+++ b/pkgs/by-name/et/ettercap/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ettercap";
-  version = "0.8.5.1";
+  version = "0.8.5.2";
 
   src = fetchFromGitHub {
     owner = "Ettercap";
     repo = "ettercap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HTHrQTHs3WKQXbfFbtVixACwEaiiYIivdqgaFHKIB3M=";
+    hash = "sha256-TebkIBTiyta2aZ8ZPxYW4367aAOHZxtVVb4pjP6aqPA=";
   };
 
   strictDeps = true;
