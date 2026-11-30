From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] selene: 0.32.0 -> 0.33.0
Date: Mon, 30 Nov 2026 22:07:12 +0000
Message-ID: <595818.patch.084feab8daa7@nixpkgs.nixlore.dev>
In-Reply-To: <595818@nixpkgs.nixlore.dev>
References: <595818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595818/commits/084feab8daa7fac77f6ccc3cd9eb755357678028
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/selene/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/selene/package.nix b/pkgs/by-name/se/selene/package.nix
index 3320c49d5b4d..a4eb57bf9a5a 100644
--- a/pkgs/by-name/se/selene/package.nix
+++ b/pkgs/by-name/se/selene/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "selene";
-  version = "0.32.0";
+  version = "0.33.0";
 
   src = fetchFromGitHub {
     owner = "kampfkarren";
     repo = "selene";
     tag = finalAttrs.version;
-    hash = "sha256-uTeUEYVQ/bfLP98+gqRlZdqQxyTAeUW0+14ftl7Mfcw=";
+    hash = "sha256-4HNlLs/ZwYRt4sicFguVEIJHENfMgH/EMiAT4GJtJck=";
   };
 
-  cargoHash = "sha256-jJJgwzvnyv8W/OBiOne/Kf+DzagDJSUBCRCZIPcWlII=";
+  cargoHash = "sha256-zmYHK/D4JzLYYEOJKwpDU0SvhYpiboy7jQ7i8lbB9X4=";
 
   nativeBuildInputs = lib.optionals robloxSupport [
     pkg-config
