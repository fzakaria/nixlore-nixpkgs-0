From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jose: 14 -> 15
Date: Mon, 08 Jun 2026 10:42:19 +0000
Message-ID: <529473.patch.6187f527f5d6@nixpkgs.nixlore.dev>
In-Reply-To: <529473@nixpkgs.nixlore.dev>
References: <529473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529473/commits/6187f527f5d6e8d46f417db70ef98bfa5f76355b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jose/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jo/jose/package.nix b/pkgs/by-name/jo/jose/package.nix
index 1414d2fcbf2e..a0b449cbbe8d 100644
--- a/pkgs/by-name/jo/jose/package.nix
+++ b/pkgs/by-name/jo/jose/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jose";
-  version = "14";
+  version = "15";
 
   src = fetchFromGitHub {
     owner = "latchset";
     repo = "jose";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-rMNPJaCtVpbwIkMQzBNpmRct6S/NelTwjmsuB0RP6R8=";
+    hash = "sha256-zfwo4axQuCKHtP7W3qacZqoo+Dkp5q4RKW34HeBxgOQ=";
   };
 
   nativeBuildInputs = [
