From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] ettercap: 0.8.5.1 -> 0.8.5.2
Date: Wed, 25 Nov 2026 10:07:16 +0000
Message-ID: <592968.patch.bc00c5f47574@nixpkgs.nixlore.dev>
In-Reply-To: <592968@nixpkgs.nixlore.dev>
References: <592968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592968/commits/bc00c5f475749deeead8eee37883618d7216747e
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 88ca7e1eeabf5cf9f2d95a2ad99352bd5ee2aa83)
---
 pkgs/by-name/et/ettercap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/et/ettercap/package.nix b/pkgs/by-name/et/ettercap/package.nix
index 96830948d44e..89f8140785ba 100644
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
