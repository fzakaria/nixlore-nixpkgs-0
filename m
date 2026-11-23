From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisper-ctranslate2: 0.5.8 -> 0.5.9
Date: Mon, 23 Nov 2026 08:10:27 +0000
Message-ID: <592003.patch.443294237950@nixpkgs.nixlore.dev>
In-Reply-To: <592003@nixpkgs.nixlore.dev>
References: <592003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592003/commits/4432942379502eb8838905bd694981c32074911c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisper-ctranslate2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whisper-ctranslate2/package.nix b/pkgs/by-name/wh/whisper-ctranslate2/package.nix
index 50d1afea9d06..35b055eea258 100644
--- a/pkgs/by-name/wh/whisper-ctranslate2/package.nix
+++ b/pkgs/by-name/wh/whisper-ctranslate2/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "whisper-ctranslate2";
-  version = "0.5.8";
+  version = "0.5.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Softcatala";
     repo = "whisper-ctranslate2";
     tag = finalAttrs.version;
-    hash = "sha256-1gw72ZY9i47rKmWsJMyiy57IQpoEJLw58OrcytLp924=";
+    hash = "sha256-cAIz95OLz4A6XP4oeQGkhxG19VH5Y9Y92YMesq2ixAs=";
   };
 
   build-system = [ python3Packages.setuptools ];
