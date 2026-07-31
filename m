From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] endlessh-go: 2026.0328.0 -> 2026.0730.0
Date: Fri, 31 Jul 2026 07:32:30 +0000
Message-ID: <547660.patch.ffb48cbffba3@nixpkgs.nixlore.dev>
In-Reply-To: <547660@nixpkgs.nixlore.dev>
References: <547660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547660/commits/ffb48cbffba3dba27721c06e8074f0b4861ce8cb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/endlessh-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/endlessh-go/package.nix b/pkgs/by-name/en/endlessh-go/package.nix
index 89b0647bc23c..ffbe8e32303f 100644
--- a/pkgs/by-name/en/endlessh-go/package.nix
+++ b/pkgs/by-name/en/endlessh-go/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "endlessh-go";
-  version = "2026.0328.0";
+  version = "2026.0730.0";
 
   src = fetchFromGitHub {
     owner = "shizunge";
     repo = "endlessh-go";
     rev = finalAttrs.version;
-    hash = "sha256-EiIWgyAHAJrloIztKX1oZaSNNSG4t2OaVYyLTfJCkLU=";
+    hash = "sha256-jNU8PWKFhOl4cFHaKfypsOt8tWoVr2rymR8tVYxnxgc=";
   };
 
-  vendorHash = "sha256-HumLc9u7jVFk7228SYHptBEOSRdLp4r5QECYlYrO6KY=";
+  vendorHash = "sha256-bJ7EaD0BQKQCww7ZLCz5Fqi8dy1w9RhRxwKGBQEEkN0=";
 
   env.CGO_ENABLED = 0;
 
