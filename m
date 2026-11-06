From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sail: 0.7.2 -> 0.7.3
Date: Fri, 06 Nov 2026 03:40:46 +0000
Message-ID: <583854.patch.b68f9646122b@nixpkgs.nixlore.dev>
In-Reply-To: <583854@nixpkgs.nixlore.dev>
References: <583854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583854/commits/b68f9646122b063446ee5e338f756410fb026e54
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sail/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/sail/package.nix b/pkgs/by-name/sa/sail/package.nix
index 616a422f61aa..219b3eddef50 100644
--- a/pkgs/by-name/sa/sail/package.nix
+++ b/pkgs/by-name/sa/sail/package.nix
@@ -16,16 +16,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sail";
-  version = "0.7.2";
+  version = "0.7.3";
 
   src = fetchFromGitHub {
     owner = "lakehq";
     repo = "sail";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IKGUK0BkgrnfRYe36X9MwRf/0/+x4u6cKSwUv4WRCvg=";
+    hash = "sha256-aYxFA0fUJONk6SB8dIlxVqPK3rd1YW6JMYcNseqI4Kg=";
   };
 
-  cargoHash = "sha256-RjgvMjtRKiVe9QufzlTblEt9tReqjWuVJeTEMwAis3E=";
+  cargoHash = "sha256-icNh2aYZBVvhm+Ktx+o1kSQ4GmGS10TVIdwh6ngqHv0=";
 
   cargoBuildFlags = [
     "-p"
