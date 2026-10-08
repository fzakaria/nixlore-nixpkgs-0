From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/48] galene-file-transfer: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:15 +0000
Message-ID: <571819.patch.935732778cc8@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/935732778cc87c1a6cb34fc69bad3a48209c8f09
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/galene-file-transfer/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ga/galene-file-transfer/package.nix b/pkgs/by-name/ga/galene-file-transfer/package.nix
index 43b4c8619486..12532128d336 100644
--- a/pkgs/by-name/ga/galene-file-transfer/package.nix
+++ b/pkgs/by-name/ga/galene-file-transfer/package.nix
@@ -24,8 +24,6 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-Z2IYZtB2PAxJD8993reu+ldTG3LdPLNMbr9pP2NUBMA=";
 
-  strictDeps = true;
-
   ldflags = [
     "-s"
     "-w"
