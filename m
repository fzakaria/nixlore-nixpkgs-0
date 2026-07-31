From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picard-tools: 3.4.0 -> 3.5.0
Date: Fri, 31 Jul 2026 20:19:26 +0000
Message-ID: <547889.patch.1630670a4ce0@nixpkgs.nixlore.dev>
In-Reply-To: <547889@nixpkgs.nixlore.dev>
References: <547889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547889/commits/1630670a4ce08cae5b63181105d77706f2047819
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picard-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/picard-tools/package.nix b/pkgs/by-name/pi/picard-tools/package.nix
index 5d4499cd5c73..b9e74dc8c3e7 100644
--- a/pkgs/by-name/pi/picard-tools/package.nix
+++ b/pkgs/by-name/pi/picard-tools/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "picard-tools";
-  version = "3.4.0";
+  version = "3.5.0";
 
   src = fetchurl {
     url = "https://github.com/broadinstitute/picard/releases/download/${finalAttrs.version}/picard.jar";
-    sha256 = "sha256-52EowoOIn8WDyd6jOjt0SJdMBn0QLJ41vhUmQtTV+QE=";
+    sha256 = "sha256-t9l4YcOlS6WkIfWjF/ODgvlVgDhi0w70rKK83FSUNjE=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
