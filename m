From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisper-ctranslate2: 0.5.7 -> 0.5.8
Date: Tue, 06 Oct 2026 22:44:20 +0000
Message-ID: <571095.patch.34b77314858e@nixpkgs.nixlore.dev>
In-Reply-To: <571095@nixpkgs.nixlore.dev>
References: <571095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571095/commits/34b77314858e9137319e0cf0a7495c0d722b729f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisper-ctranslate2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whisper-ctranslate2/package.nix b/pkgs/by-name/wh/whisper-ctranslate2/package.nix
index 08bd23873124..b0576a93a8ee 100644
--- a/pkgs/by-name/wh/whisper-ctranslate2/package.nix
+++ b/pkgs/by-name/wh/whisper-ctranslate2/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "whisper-ctranslate2";
-  version = "0.5.7";
+  version = "0.5.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Softcatala";
     repo = "whisper-ctranslate2";
     tag = finalAttrs.version;
-    hash = "sha256-fbdvbmrZWQoqri6iZMDbElXX/sfv6gu0NDjglviLxO4=";
+    hash = "sha256-1gw72ZY9i47rKmWsJMyiy57IQpoEJLw58OrcytLp924=";
   };
 
   build-system = [ python3Packages.setuptools ];
