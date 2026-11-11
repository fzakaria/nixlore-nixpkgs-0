From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anda: 0.8.13 -> 0.8.14
Date: Wed, 11 Nov 2026 11:24:39 +0000
Message-ID: <586678.patch.a581eb876987@nixpkgs.nixlore.dev>
In-Reply-To: <586678@nixpkgs.nixlore.dev>
References: <586678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586678/commits/a581eb8769871bf05e6c2c9838aaeee22c990ec6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anda/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/anda/package.nix b/pkgs/by-name/an/anda/package.nix
index 0344f558d531..24e6e23ebe1d 100644
--- a/pkgs/by-name/an/anda/package.nix
+++ b/pkgs/by-name/an/anda/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "anda";
-  version = "0.8.13";
+  version = "0.8.14";
 
   src = fetchFromGitHub {
     owner = "FyraLabs";
     repo = "anda";
     tag = finalAttrs.version;
-    hash = "sha256-cfGYUlDxrTDtu8zgMgSTsCP/7HWp03cinRqGnniP9GE=";
+    hash = "sha256-bha3bZcweA6ciUtazKsYkXXiG5LOagqJ2no9xYWK+A4=";
   };
 
-  cargoHash = "sha256-jy0/PApr54SgLZkPMOENK4oCZNakYFXzXes9dLFKY3k=";
+  cargoHash = "sha256-oha0Tlv968N8qDv/kSxO2N+SKXgCInvI4kMrCaprBFw=";
 
   __structuredAttrs = true;
 
