From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vengi-tools: 0.1.0 -> 0.4.0
Date: Thu, 26 Feb 2026 13:14:24 +0000
Message-ID: <494363.patch.3009da88b4ad@nixpkgs.nixlore.dev>
In-Reply-To: <494363@nixpkgs.nixlore.dev>
References: <494363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494363/commits/3009da88b4ad0677b6f2efa3ffa9ed142708df09
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vengi-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/vengi-tools/package.nix b/pkgs/by-name/ve/vengi-tools/package.nix
index 4f81c29e1ffe..476e0330e315 100644
--- a/pkgs/by-name/ve/vengi-tools/package.nix
+++ b/pkgs/by-name/ve/vengi-tools/package.nix
@@ -34,13 +34,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vengi-tools";
-  version = "0.1.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "vengi-voxel";
     repo = "vengi";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-YSqMhwgCdJNf8sehwgPHhr/Nu6jKXCeszuRp3hPqz7g=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2ZiRN+59oJL0Bgd0D78w8FLoBCwzVTlo0SgsMJY8Jxk=";
   };
 
   prePatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
