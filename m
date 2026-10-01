From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vtm: 2026.09.20 -> 2026.09.29
Date: Thu, 01 Oct 2026 01:58:12 +0000
Message-ID: <568855.patch.58e67e61070f@nixpkgs.nixlore.dev>
In-Reply-To: <568855@nixpkgs.nixlore.dev>
References: <568855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568855/commits/58e67e61070f0d2facd821904888c2b8a5ff904e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vt/vtm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vt/vtm/package.nix b/pkgs/by-name/vt/vtm/package.nix
index 32f50a1d3f8f..0d5505154fc6 100644
--- a/pkgs/by-name/vt/vtm/package.nix
+++ b/pkgs/by-name/vt/vtm/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vtm";
-  version = "2026.09.20";
+  version = "2026.09.29";
 
   src = fetchFromGitHub {
     owner = "directvt";
     repo = "vtm";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-MiW/dkPG2b0kmgWVcUoMS/snRfjFyqpDfq84j6BEs3U=";
+    hash = "sha256-SXVvSnGq9rTCw8SG3jO1f4KAmf5kf5XPxY2fxk0kdlk=";
   };
 
   nativeBuildInputs = [
