From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] skewrun: 1.1.1 -> 1.2.0
Date: Sat, 25 Jul 2026 21:40:52 +0000
Message-ID: <545770.patch.67e941c90f54@nixpkgs.nixlore.dev>
In-Reply-To: <545770@nixpkgs.nixlore.dev>
References: <545770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545770/commits/67e941c90f5472fa406052e8eae299218019f131
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skewrun/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/skewrun/package.nix b/pkgs/by-name/sk/skewrun/package.nix
index 79966fa1ceb9..d5372c2feb9b 100644
--- a/pkgs/by-name/sk/skewrun/package.nix
+++ b/pkgs/by-name/sk/skewrun/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "skewrun";
-  version = "1.1.1";
+  version = "1.2.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "JVBotelho";
     repo = "skewrun";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-C4LF2am3gnQb+k9cdfB2xcszZ5imRBwz0ldP0gjfXRs=";
+    hash = "sha256-FGEjAJnxROi+M7GVJdCkfYJCE8PnSjxw+3dw879Jezg=";
   };
 
-  cargoHash = "sha256-hGJvirVLtP1ondLxJuyfiV7Y0+pGt8Pu3lzLAhRYtoo=";
+  cargoHash = "sha256-Lh7CqwFjG1bR9kN0fhCE/FYAhO5wHvlBYxiBRxU/Xio=";
 
   buildInputs = [
     libfaketime
