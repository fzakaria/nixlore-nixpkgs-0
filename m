From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb-tools: 100.18.0 -> tools-4100-prestack-v2
Date: Wed, 30 Sep 2026 21:57:36 +0000
Message-ID: <568794.patch.52c0e358b576@nixpkgs.nixlore.dev>
In-Reply-To: <568794@nixpkgs.nixlore.dev>
References: <568794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568794/commits/52c0e358b576c76cd662403911c2a282edd55aa4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongodb-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mongodb-tools/package.nix b/pkgs/by-name/mo/mongodb-tools/package.nix
index dd95806f8c2f..cb04d201264d 100644
--- a/pkgs/by-name/mo/mongodb-tools/package.nix
+++ b/pkgs/by-name/mo/mongodb-tools/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "mongo-tools";
-  version = "100.18.0";
+  version = "tools-4100-prestack-v2";
 
   src = fetchFromGitHub {
     owner = "mongodb";
     repo = "mongo-tools";
     tag = finalAttrs.version;
-    hash = "sha256-cNz5qQhTcW7hBdvXQRnnnvIz4UpC0ZmFVxMfxUSJ2y8=";
+    hash = "sha256-1dZV9IyAxGN7bl/SGm2PGK17ZopeRTFSlVRRdaUzoy0=";
   };
 
   vendorHash = null;
