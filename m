From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anewer: 0.2.1 -> 0.2.2
Date: Mon, 31 Aug 2026 17:55:34 +0000
Message-ID: <558486.patch.9acb1e1fa973@nixpkgs.nixlore.dev>
In-Reply-To: <558486@nixpkgs.nixlore.dev>
References: <558486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558486/commits/9acb1e1fa97340777bec0c7f160a0f670476d28a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anewer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/anewer/package.nix b/pkgs/by-name/an/anewer/package.nix
index d04ed399a368..08be27ae15da 100644
--- a/pkgs/by-name/an/anewer/package.nix
+++ b/pkgs/by-name/an/anewer/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "anewer";
-  version = "0.2.1";
+  version = "0.2.2";
 
   src = fetchFromGitHub {
     owner = "ysf";
     repo = "anewer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FyK0AvwGAFmxswrf42ZBzYCZdZ7X0goQRCUpqFOTD9o=";
+    hash = "sha256-h18La0Xu0SX4yR3TkNCttxNOTLli3tLTifvvL6EpPnM=";
   };
 
-  cargoHash = "sha256-7qOfGHS9WPsdBUOjWztkIrkr+krfw84aEf9+5fvmhXM=";
+  cargoHash = "sha256-c2AztEVbmY8AzdDHEqZcFLu3OaN2UtSXWU8fd+11doU=";
 
   doInstallCheck = true;
 
