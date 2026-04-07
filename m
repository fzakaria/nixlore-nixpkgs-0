From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] govee2mqtt: 2025.11.25-60a39bcc -> 2026.03.25-ab9deb66
Date: Tue, 07 Apr 2026 18:50:51 +0000
Message-ID: <507689.patch.98f4613e30a9@nixpkgs.nixlore.dev>
In-Reply-To: <507689@nixpkgs.nixlore.dev>
References: <507689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507689/commits/98f4613e30a9d24c0c6c1cef01d2b36192a234c0
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wez/govee2mqtt/blob/91583538eb62cbcb572b7e79277e9886d8e85d9d/addon/CHANGELOG.md
---
 pkgs/by-name/go/govee2mqtt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/govee2mqtt/package.nix b/pkgs/by-name/go/govee2mqtt/package.nix
index 8246ae72df31..0ac80fbdb4f7 100644
--- a/pkgs/by-name/go/govee2mqtt/package.nix
+++ b/pkgs/by-name/go/govee2mqtt/package.nix
@@ -8,13 +8,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "govee2mqtt";
-  version = "2025.11.25-60a39bcc";
+  version = "2026.03.25-ab9deb66";
 
   src = fetchFromGitHub {
     owner = "wez";
     repo = "govee2mqtt";
     tag = finalAttrs.version;
-    hash = "sha256-8N/qQHJvVKWdlPQDbLskGw9le0L7yzTwxwz1w4cFu5g=";
+    hash = "sha256-APGvE5BIYgZtAWbM9DGJFuGyI3715g8Gyxou8uhspdM=";
   };
 
   cargoPatches = [
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace '"assets"' '"${placeholder "out"}/share/govee2mqtt/assets"'
   '';
 
-  cargoHash = "sha256-rs3wfvotR2p7jC6dn+JkTLJxVBtQR/IWgM9KmoYSelA=";
+  cargoHash = "sha256-XIdWxhyARhAHV0IZXOHOl4mHFS5/4Is74B4615jYeDs=";
 
   nativeBuildInputs = [ pkg-config ];
 
