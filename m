From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] statik: 0.1.7 -> 0.1.8
Date: Sun, 11 Jan 2026 05:00:11 +0000
Message-ID: <478926.patch.a1635f4616d5@nixpkgs.nixlore.dev>
In-Reply-To: <478926@nixpkgs.nixlore.dev>
References: <478926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478926/commits/a1635f4616d550c25d0b385cd7ac9ae7794a1f83
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/statik/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/statik/package.nix b/pkgs/by-name/st/statik/package.nix
index 40da9694222e..9004a89bab9a 100644
--- a/pkgs/by-name/st/statik/package.nix
+++ b/pkgs/by-name/st/statik/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "statik";
-  version = "0.1.7";
+  version = "0.1.8";
 
   src = fetchFromGitHub {
     owner = "rakyll";
     repo = "statik";
     rev = "v${version}";
-    sha256 = "ahsNiac/3I2+PUqc90E73Brb99M68ewh9nWXoupfE3g=";
+    sha256 = "sha256-GfXYlkzPESu9Szl+g90oB2ldrCS5aAOt9m+WPOOXhIE=";
   };
 
   vendorHash = null;
