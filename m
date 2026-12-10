From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parlay: 0.11.0 -> 0.11.1
Date: Thu, 10 Dec 2026 12:15:44 +0000
Message-ID: <600321.patch.330ab16a68d3@nixpkgs.nixlore.dev>
In-Reply-To: <600321@nixpkgs.nixlore.dev>
References: <600321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600321/commits/330ab16a68d3b31adcee4f4ffe054c30fc17588b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parlay/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/parlay/package.nix b/pkgs/by-name/pa/parlay/package.nix
index 7f8b16f0c2a1..700987e48f24 100644
--- a/pkgs/by-name/pa/parlay/package.nix
+++ b/pkgs/by-name/pa/parlay/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "parlay";
-  version = "0.11.0";
+  version = "0.11.1";
 
   src = fetchFromGitHub {
     owner = "snyk";
     repo = "parlay";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-bLukosGqyRnvQ4fwntE2lV7VbQNY5MDIfaX/WXBfTuA=";
+    hash = "sha256-JWhOjY90/L/tPHXvf5wrL1RfI3tsVd5GrlDZZqXDknA=";
   };
 
-  vendorHash = "sha256-X/cgNdsUG0Ics/DCk1HOdzez9Ewwm1odFL1EiyFv1Sw=";
+  vendorHash = "sha256-GRn4ZRbo1nRpZkFgu3vGbVXMnrvD1iF9fVheTGVLLBw=";
 
   passthru.updateScript = nix-update-script { };
 
