From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goverter: 1.11.0 -> 1.11.1
Date: Tue, 13 Oct 2026 18:55:41 +0000
Message-ID: <573722.patch.88376d80d65c@nixpkgs.nixlore.dev>
In-Reply-To: <573722@nixpkgs.nixlore.dev>
References: <573722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573722/commits/88376d80d65cb499d91569a174c6a78ad0bcdb24
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goverter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goverter/package.nix b/pkgs/by-name/go/goverter/package.nix
index 4ab08e5bde2c..a0dbe2982657 100644
--- a/pkgs/by-name/go/goverter/package.nix
+++ b/pkgs/by-name/go/goverter/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "goverter";
-  version = "1.11.0";
+  version = "1.11.1";
 
   src = fetchFromGitHub {
     owner = "jmattheis";
     repo = "goverter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/5Wdu0mfzOSI7vsDwuVPIEX1hLecUHNW16Lm/14XB9c=";
+    hash = "sha256-PPGH4AqlBNBL0xsUNLmMqBEjlcQVpe/9HakLGTJPYC4=";
   };
 
-  vendorHash = "sha256-4laZspdBxhXlmSV5dBNfMPkZ7h/iWcaTIKG4q12Lfb8=";
+  vendorHash = "sha256-SVrjjnYe6Zge114Zlz1iwbeaih2VzV2XTiENuNcC1g8=";
 
   subPackages = [ "cmd/goverter" ];
 
