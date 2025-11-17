From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libcpr: 1.12.0 -> 1.13.0
Date: Mon, 17 Nov 2025 18:53:23 +0000
Message-ID: <462651.patch.2447d64db0ae@nixpkgs.nixlore.dev>
In-Reply-To: <462651@nixpkgs.nixlore.dev>
References: <462651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462651/commits/2447d64db0aebb0fbd05ab5f1d4901e95f2415f8
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcpr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcpr/package.nix b/pkgs/by-name/li/libcpr/package.nix
index ac574f74103c..94cb2361d46a 100644
--- a/pkgs/by-name/li/libcpr/package.nix
+++ b/pkgs/by-name/li/libcpr/package.nix
@@ -9,7 +9,7 @@
 }:
 
 let
-  version = "1.12.0";
+  version = "1.13.0";
 in
 stdenv.mkDerivation {
   pname = "libcpr";
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
     owner = "libcpr";
     repo = "cpr";
     rev = version;
-    hash = "sha256-OkOyh2ibt/jX/Dc+TB1uSlWtzEhdSQwHVN96oCOh2yM=";
+    hash = "sha256-qoNA88GL9Yv3r/7UsZduYXuyrQVxfFY/0P6RfLqT5Uw=";
   };
 
   nativeBuildInputs = [
