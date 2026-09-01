From: "Gregory Presser" <gpress2222@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] convertx: pin typescript to typescript_5
Date: Tue, 01 Sep 2026 19:10:14 +0000
Message-ID: <558890.patch.ab63f21edc75@nixpkgs.nixlore.dev>
In-Reply-To: <558890@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890/commits/ab63f21edc75e4900426b77fb70b4c36428e091d
X-GitHub-Login: GIP2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/convertx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/convertx/package.nix b/pkgs/by-name/co/convertx/package.nix
index 23102358aa84..33fb96f5d078 100644
--- a/pkgs/by-name/co/convertx/package.nix
+++ b/pkgs/by-name/co/convertx/package.nix
@@ -6,7 +6,7 @@
   # Build deps
   bun,
   tailwindcss_4,
-  typescript,
+  typescript_5,
   makeBinaryWrapper,
 
   # Runtime deps
@@ -81,7 +81,7 @@ stdenvNoCC.mkDerivation {
   nativeBuildInputs = [
     makeBinaryWrapper
     tailwindcss_4
-    typescript
+    typescript_5
   ];
 
   dontConfigure = true;
