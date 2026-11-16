From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextdns: 1.49.0 -> 1.50.2
Date: Mon, 16 Nov 2026 02:35:13 +0000
Message-ID: <588855.patch.8dd572f43da6@nixpkgs.nixlore.dev>
In-Reply-To: <588855@nixpkgs.nixlore.dev>
References: <588855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588855/commits/8dd572f43da6bb43318ee2c8dcca51c08b5e976e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextdns/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/nextdns/package.nix b/pkgs/by-name/ne/nextdns/package.nix
index f959b118665f..e4b37c24f79a 100644
--- a/pkgs/by-name/ne/nextdns/package.nix
+++ b/pkgs/by-name/ne/nextdns/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "nextdns";
-  version = "1.49.0";
+  version = "1.50.2";
 
   __structuredAttrs = true;
 
@@ -16,11 +16,11 @@ buildGoModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "nextdns";
     repo = "nextdns";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-kBmLVBwzt+oqM3Hx8qeyMuOw9bNU+r2FDueUTWWae8Q=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RR63A3+RXlEodNl6Bn0KyYyZSgSjicLmfR8pbu5/eOk=";
   };
 
-  vendorHash = "sha256-sDofbS1kq3nQDufxiYse4uxcPE1oTSITsI6RU7pFFSM=";
+  vendorHash = "sha256-3Evnbwg3Q2SrmJUrPIEirMeHYnySofS4EEGvd7x6H7E=";
 
   ldflags = [
     "-s"
