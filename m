From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sail: 0.7.3 -> 0.8.0
Date: Wed, 09 Dec 2026 11:13:58 +0000
Message-ID: <599785.patch.37a936859f2b@nixpkgs.nixlore.dev>
In-Reply-To: <599785@nixpkgs.nixlore.dev>
References: <599785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599785/commits/37a936859f2b76c016872d8057aa285760461dee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sail/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/sail/package.nix b/pkgs/by-name/sa/sail/package.nix
index 219b3eddef50..0c0e561ca590 100644
--- a/pkgs/by-name/sa/sail/package.nix
+++ b/pkgs/by-name/sa/sail/package.nix
@@ -16,16 +16,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sail";
-  version = "0.7.3";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "lakehq";
     repo = "sail";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aYxFA0fUJONk6SB8dIlxVqPK3rd1YW6JMYcNseqI4Kg=";
+    hash = "sha256-Sn8jBHNKc3Za7SN8H8nSqhy0AF6xUpmXZFNdno9P/gI=";
   };
 
-  cargoHash = "sha256-icNh2aYZBVvhm+Ktx+o1kSQ4GmGS10TVIdwh6ngqHv0=";
+  cargoHash = "sha256-FDPbBTgsjzQaQMK7dwc6HJQqXSIoawvhnpdjwk+r9UI=";
 
   cargoBuildFlags = [
     "-p"
