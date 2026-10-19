From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rusty-psn-gui: 0.6.0 -> 0.7.1
Date: Mon, 19 Oct 2026 19:17:12 +0000
Message-ID: <576077.patch.48c5f27b3112@nixpkgs.nixlore.dev>
In-Reply-To: <576077@nixpkgs.nixlore.dev>
References: <576077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576077/commits/48c5f27b3112f0c9a1ae19cddef6711462288d0c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rusty-psn/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rusty-psn/package.nix b/pkgs/by-name/ru/rusty-psn/package.nix
index 3e2d35c0886e..de2f673c8d20 100644
--- a/pkgs/by-name/ru/rusty-psn/package.nix
+++ b/pkgs/by-name/ru/rusty-psn/package.nix
@@ -24,16 +24,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "rusty-psn";
-  version = "0.6.0";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "RainbowCookie32";
     repo = "rusty-psn";
     tag = "v${version}";
-    hash = "sha256-xdhNwKWJ2DjwKAPCeW26Ccl7oCmWdlNoAdZQKcDU8Ew=";
+    hash = "sha256-f15De29bv2ZG2963p/8bDVLBTIT/dBXK57X4mYW6FLA=";
   };
 
-  cargoHash = "sha256-Kf/+5u1zPLNCFhT+IDvFWnrG4TfcjzJjaTw8w0vyfi0=";
+  cargoHash = "sha256-/TNnG/CeyGhySIFWjmxqL2UsLFslF+/B0POvoQyFO9w=";
 
   # Tests require network access
   doCheck = false;
