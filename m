From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fly: 8.3.3 -> 8.3.4
Date: Wed, 25 Nov 2026 23:13:36 +0000
Message-ID: <593336.patch.b92c745bbe10@nixpkgs.nixlore.dev>
In-Reply-To: <593336@nixpkgs.nixlore.dev>
References: <593336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593336/commits/b92c745bbe10c6ac7ec51a5adce347deb00bca60
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fly/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/fly/package.nix b/pkgs/by-name/fl/fly/package.nix
index 3028db87445a..046cd702bf78 100644
--- a/pkgs/by-name/fl/fly/package.nix
+++ b/pkgs/by-name/fl/fly/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "fly";
-  version = "8.3.3";
+  version = "8.3.4";
 
   src = fetchFromGitHub {
     owner = "concourse";
     repo = "concourse";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-bOdAU1v/25jHG+kSRREZYqqt+Ll4OHXpBANGIQFfslQ=";
+    hash = "sha256-lnkklquqqhI1jnLxyJiOgFw0kbyHBNsVrhzT8zy+xNY=";
   };
 
   vendorHash = "sha256-eHqmtyqBmf8ZNYZfa4Mcr3Bqo/Dly6o6Hd0bXwgFLPE=";
