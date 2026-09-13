From: "Alejandro Quintanar" <alejandro@quihel.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] term39: 1.5.1 -> 1.6.0
Date: Sun, 13 Sep 2026 15:17:45 +0000
Message-ID: <562914.patch.4f1eda08bfe0@nixpkgs.nixlore.dev>
In-Reply-To: <562914@nixpkgs.nixlore.dev>
References: <562914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562914/commits/4f1eda08bfe0ad554dc54b4094673b00d9629860
X-GitHub-Login: alejandroqh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/term39/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/term39/package.nix b/pkgs/by-name/te/term39/package.nix
index 11844b144293..26e9dac766f3 100644
--- a/pkgs/by-name/te/term39/package.nix
+++ b/pkgs/by-name/te/term39/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "term39";
-  version = "1.5.1";
+  version = "1.6.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "alejandroqh";
     repo = "term39";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IFJXBTjGedDl+FY7HDE5p+jYqA3c5EHHxQfn8hPY/es=";
+    hash = "sha256-LyrlbxiFBpnCkzOtgASX1WKrJ1BajaXdOsJJEO9Cq18=";
   };
 
-  cargoHash = "sha256-RguJr5xtuLcn4OO/8hmg06AmUT6WPzGtCpB0J+xw8+I=";
+  cargoHash = "sha256-TSSUetkXACBLxou5CXsmpGLKuY9fEFYGbGmhBcm9JQY=";
 
   nativeBuildInputs = [
     pkg-config
@@ -32,6 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Modern, retro-styled terminal multiplexer with a classic MS-DOS aesthetic";
     homepage = "https://github.com/alejandroqh/term39";
+    changelog = "https://github.com/alejandroqh/term39/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ alejandroqh ];
     mainProgram = "term39";
