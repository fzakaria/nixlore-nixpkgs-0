From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neonmodem: 1.1.0 -> 2.1.0
Date: Sun, 11 Oct 2026 16:33:53 +0000
Message-ID: <572880.patch.c91fb8809127@nixpkgs.nixlore.dev>
In-Reply-To: <572880@nixpkgs.nixlore.dev>
References: <572880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572880/commits/c91fb880912785e8e29a3c4638d45d03b75fde2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neonmodem/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/neonmodem/package.nix b/pkgs/by-name/ne/neonmodem/package.nix
index 1b6332986fb8..5006159f439d 100644
--- a/pkgs/by-name/ne/neonmodem/package.nix
+++ b/pkgs/by-name/ne/neonmodem/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "neonmodem";
-  version = "1.1.0";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "mrusme";
     repo = "neonmodem";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-O12zkygenzSMNwV5gqJuW5/vCblU/ebbT/0JotrfNiQ=";
+    hash = "sha256-ylCymQ4rOQH1ztzckuAQAhCufkr20pRVbzlZyZMAt9U=";
   };
 
-  vendorHash = "sha256-PAtt72mGPDyS1wZMHOwrO8crC0mJ1GPAIm3i5T16xQY=";
+  vendorHash = "sha256-xpe2MZzv4u6rTMQ+8h4dU7eiGz0sYhEjdjCprjLc9yU=";
 
   passthru.updateScript = nix-update-script { };
 
