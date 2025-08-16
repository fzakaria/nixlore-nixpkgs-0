From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] galene-stt: 0.1 -> 0.3
Date: Sat, 16 Aug 2025 22:47:33 +0000
Message-ID: <434332.patch.92d3ce147cd8@nixpkgs.nixlore.dev>
In-Reply-To: <434332@nixpkgs.nixlore.dev>
References: <434332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434332/commits/92d3ce147cd8fc83c0fad32b12da84270c53453b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/galene-stt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ga/galene-stt/package.nix b/pkgs/by-name/ga/galene-stt/package.nix
index 36caefe6d6a1..345b6cdbbc21 100644
--- a/pkgs/by-name/ga/galene-stt/package.nix
+++ b/pkgs/by-name/ga/galene-stt/package.nix
@@ -15,16 +15,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "galene-stt";
-  version = "0.1";
+  version = "0.3";
 
   src = fetchFromGitHub {
     owner = "jech";
     repo = "galene-stt";
     tag = "galene-stt-${finalAttrs.version}";
-    hash = "sha256-uW1b5T+p7KGvqt+PlR9d7bo62V+URHniS45sZP/VuLQ=";
+    hash = "sha256-rYYSGlBaJfuxOyuJFEKqUI0+Slbvta+VYeapO6ZgF/E=";
   };
 
-  vendorHash = "sha256-UFOxo8jq+gxN1dkM2A/BQqtT9ggIp7qovFRLv3Q6Io0=";
+  vendorHash = "sha256-uQkZ7qZF/gh6LWoBWSA4XEsAglbI6tuvft0NLHMBR8E=";
 
   # Not necessary, but feels cleaner to pull it in like that
   postPatch = ''
