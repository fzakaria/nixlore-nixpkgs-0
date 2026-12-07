From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vi-mongo: 0.3.2 -> 0.3.3
Date: Mon, 07 Dec 2026 13:37:01 +0000
Message-ID: <598768.patch.3c877d5d2ae4@nixpkgs.nixlore.dev>
In-Reply-To: <598768@nixpkgs.nixlore.dev>
References: <598768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598768/commits/3c877d5d2ae42790432f23b16d6af1ed9604b16a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vi-mongo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vi-mongo/package.nix b/pkgs/by-name/vi/vi-mongo/package.nix
index c0160f68098d..0bdc443d8bc0 100644
--- a/pkgs/by-name/vi/vi-mongo/package.nix
+++ b/pkgs/by-name/vi/vi-mongo/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "vi-mongo";
-  version = "0.3.2";
+  version = "0.3.3";
 
   src = fetchFromGitHub {
     owner = "kopecmaciej";
     repo = "vi-mongo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gz+SHBp1XPuR72lfIld0pGa6yTlN02MVSQZhXALnBmc=";
+    hash = "sha256-PYNgT2Yh5132cHQKyaI3+3irEKfPI5jUNJSxxxLoPeo=";
   };
 
   vendorHash = "sha256-CuFoH6crS6BOsSj2hNGw7loi4RixHbyJGySfxglUUmg=";
