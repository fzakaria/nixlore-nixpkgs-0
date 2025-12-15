From: "Jaco Malan" <jacomalan.12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eigenwallet: 3.5.1 -> 3.5.3
Date: Mon, 15 Dec 2025 06:48:26 +0000
Message-ID: <470939.patch.d3a68ba585f9@nixpkgs.nixlore.dev>
In-Reply-To: <470939@nixpkgs.nixlore.dev>
References: <470939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470939/commits/d3a68ba585f906f57af4b7d04dba6a33c2ba3136
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eigenwallet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ei/eigenwallet/package.nix b/pkgs/by-name/ei/eigenwallet/package.nix
index ed08ad2e6dc4..2b32ef57f9ee 100644
--- a/pkgs/by-name/ei/eigenwallet/package.nix
+++ b/pkgs/by-name/ei/eigenwallet/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eigenwallet";
-  version = "3.5.1";
+  version = "3.5.3";
 
   src = fetchurl {
     url = "https://github.com/eigenwallet/core/releases/download/${finalAttrs.version}/eigenwallet_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-+0eZWEqVkJW54ADTC2Ay6cGHqcqRBpxOYJkN5Unil0A=";
+    hash = "sha256-3JS1oFCyImXOI0iD5yMqCKjzSSuDcrfxtGWDbSDOhZ0=";
   };
 
   nativeBuildInputs = [
