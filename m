From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminus: 4.3.3 -> 4.3.5
Date: Tue, 10 Nov 2026 01:46:18 +0000
Message-ID: <585843.patch.47a0264022ad@nixpkgs.nixlore.dev>
In-Reply-To: <585843@nixpkgs.nixlore.dev>
References: <585843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585843/commits/47a0264022ad0c3c6297e0bc622174582cded85d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terminus/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terminus/package.nix b/pkgs/by-name/te/terminus/package.nix
index 99ab14ae183e..fdd3ab7b7f70 100644
--- a/pkgs/by-name/te/terminus/package.nix
+++ b/pkgs/by-name/te/terminus/package.nix
@@ -7,16 +7,16 @@ php.buildComposerProject2 (finalAttrs: {
   __structuredAttrs = true;
   strictDeps = true;
   pname = "terminus";
-  version = "4.3.3";
+  version = "4.3.5";
 
   src = fetchFromGitHub {
     owner = "pantheon-systems";
     repo = "terminus";
     tag = finalAttrs.version;
-    hash = "sha256-3+bNCHOkWqw2a2ZteIRpPNkZ1e/zttPPhA2QRLuvYzE=";
+    hash = "sha256-LF3MGmy/lrVzzTtfdGjTIkxB7bzBAzrocrAdWFXvVHM=";
   };
 
-  vendorHash = "sha256-rMzUiL3UO2RYZ8Rzu5war6iIBwdGBV+BvM75ygrRJHA=";
+  vendorHash = "sha256-T97sVpokwEWoHPfLbcKw8W02QTuPLTyfzwSnrN+NAR8=";
 
   meta = {
     description = "Standalone utility for performing operations on the Pantheon Platform";
