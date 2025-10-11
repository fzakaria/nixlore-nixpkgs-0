From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anytype: 0.50.5 -> 0.50.202510093-windowsjob
Date: Sat, 11 Oct 2025 19:42:28 +0000
Message-ID: <451101.patch.de4683a79d55@nixpkgs.nixlore.dev>
In-Reply-To: <451101@nixpkgs.nixlore.dev>
References: <451101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451101/commits/de4683a79d55c9eb0b20cbf4dd7588078a2a59d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anytype-heart/package.nix |  6 +++---
 pkgs/by-name/an/anytype/package.nix       | 10 +++++-----
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/an/anytype-heart/package.nix b/pkgs/by-name/an/anytype-heart/package.nix
index 63224ae3fe9f..782b87ae495f 100644
--- a/pkgs/by-name/an/anytype-heart/package.nix
+++ b/pkgs/by-name/an/anytype-heart/package.nix
@@ -26,16 +26,16 @@ buildGoModule (finalAttrs: {
 
   # Use only versions specified in anytype-ts middleware.version file:
   #  https://github.com/anyproto/anytype-ts/blob/v<anytype-ts-version>/middleware.version
-  version = "0.44.5";
+  version = "0.44.0-nightly.20251009.1";
 
   src = fetchFromGitHub {
     owner = "anyproto";
     repo = "anytype-heart";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wSZcDcGPKbtUWf7hYXiQrS8a4sgnbItW7bu4hxQ2yFM=";
+    hash = "sha256-3IhobtZIqBqLrgDFMHAuo0M/l99wG85CvVh0oJzcSYo=";
   };
 
-  vendorHash = "sha256-T7CPD6mbxkN1x53oe9jsS2XMqluqWv8VPPd1pnXZvlc=";
+  vendorHash = "sha256-xK3ar6IeAYoHn9iUE1/zgl6c4XvyHd8E55V5zstlyMg=";
 
   subPackages = [ "cmd/grpcserver" ];
   tags = [
diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
index b7f874c60fad..4bf70046ddc2 100644
--- a/pkgs/by-name/an/anytype/package.nix
+++ b/pkgs/by-name/an/anytype/package.nix
@@ -14,23 +14,23 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "anytype";
-  version = "0.50.5";
+  version = "0.50.202510093-windowsjob";
 
   src = fetchFromGitHub {
     owner = "anyproto";
     repo = "anytype-ts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HLYYuMtgvF0UHHnThEWSpLIZEvLxNrOtkoXEhSAT24A=";
+    hash = "sha256-94/nQz0AnCKzmfsAT5l51F55br3IH0s3RXiMvy6sFQE=";
   };
 
   locales = fetchFromGitHub {
     owner = "anyproto";
     repo = "l10n-anytype-ts";
-    rev = "aaa83aae39a7dbf59c3c8580be4700edf7481893";
-    hash = "sha256-MOR7peovTYYQR96lOoxyETY0aOH6KcB9vXCqpXKxI/4=";
+    rev = "8c8d8fa441bd3efee55911ce0a40afe13311c2ee";
+    hash = "sha256-s1xX5d5pHNWRN+mAMJg36nqa4VRpao6EyzcNFM/6X48=";
   };
 
-  npmDepsHash = "sha256-ohlHY7zw+GyaNuwI2t7dQj1bQkXH//LiyiHyi2B+/9I=";
+  npmDepsHash = "sha256-yOwVHk1J9JfDVQzRvOM/KW33Hc8CAUG7Rm0MEUv6Clw=";
 
   env = {
     ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
