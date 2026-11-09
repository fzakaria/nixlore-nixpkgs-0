From: "Arjan Schrijver" <github@anymore.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] schildi-revenge: replace jdk21 with jetbrains.jdk-no-jcef
Date: Mon, 09 Nov 2026 16:53:34 +0000
Message-ID: <585576.patch.51696dceaa59@nixpkgs.nixlore.dev>
In-Reply-To: <585576@nixpkgs.nixlore.dev>
References: <585576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585576/commits/51696dceaa59f7199133f55f8233178755e6c494
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schildi-revenge/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/schildi-revenge/package.nix b/pkgs/by-name/sc/schildi-revenge/package.nix
index ff2b76889160..740dcdd12f4c 100644
--- a/pkgs/by-name/sc/schildi-revenge/package.nix
+++ b/pkgs/by-name/sc/schildi-revenge/package.nix
@@ -5,7 +5,7 @@
   gradle_9,
   nix-update-script,
   libGL,
-  jdk21,
+  jetbrains,
   git,
   cargo,
   rustc,
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    jdk21
+    jetbrains.jdk-no-jcef
     gradle_9
     git
     cargo
