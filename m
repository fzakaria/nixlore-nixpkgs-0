From: "nolight132" <contact@nolight.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vicinae: 0.25.0 -> 0.26.3
Date: Wed, 12 Aug 2026 21:05:46 +0000
Message-ID: <552037.patch.b1737cd3248f@nixpkgs.nixlore.dev>
In-Reply-To: <552037@nixpkgs.nixlore.dev>
References: <552037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552037/commits/b1737cd3248fd61a2fdda1d5c864f46825d0e93b
X-GitHub-Login: nolight132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vicinae/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
index e1ff7a1582c6..f4fac9a6e68e 100644
--- a/pkgs/by-name/vi/vicinae/package.nix
+++ b/pkgs/by-name/vi/vicinae/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vicinae";
-  version = "0.25.0";
+  version = "0.26.3";
 
   src = fetchFromGitHub {
     owner = "vicinaehq";
     repo = "vicinae";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sK5o7d3Toq38F5uGwx+x6D/ZP6rxTPcjrDlR40WDt9c=";
+    hash = "sha256-Of1YU59mj9BZwQi7lbj/+XGaCs+MTGFCZ12bgcNbEu0=";
   };
 
   apiDeps = fetchNpmDeps {
