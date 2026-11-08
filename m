From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dalfox: 3.2.4 -> 3.3.0
Date: Sun, 08 Nov 2026 21:07:17 +0000
Message-ID: <585115.patch.61d39acd538c@nixpkgs.nixlore.dev>
In-Reply-To: <585115@nixpkgs.nixlore.dev>
References: <585115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585115/commits/61d39acd538cf287422779a959aa2fe2aec25c44
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dalfox/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/dalfox/package.nix b/pkgs/by-name/da/dalfox/package.nix
index dceaaae29585..15b2e9233c31 100644
--- a/pkgs/by-name/da/dalfox/package.nix
+++ b/pkgs/by-name/da/dalfox/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dalfox";
-  version = "3.2.4";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
     owner = "hahwul";
     repo = "dalfox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sh4Occkkk3rK+NVCitO1KrcCf7TmueTwhc/3LhAfD4E=";
+    hash = "sha256-XridFkaNi9jPiedPF1pkpz229qbzNyA1aasiDeqxXsg=";
   };
 
-  cargoHash = "sha256-KJwREnnqu0gAsGbDQX1rZmhKyJaKkMIjoWakbX9deX0=";
+  cargoHash = "sha256-62TKzWeaT+WvOaR8SZJcL/jzz0Rm4jD8g82jJFin70Y=";
 
   nativeBuildInputs = [ pkg-config ];
 
