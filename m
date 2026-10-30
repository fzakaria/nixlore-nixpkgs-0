From: "kazuya" <muftish20@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] voiceio: fix hash format to SRI base64
Date: Fri, 30 Oct 2026 22:38:11 +0000
Message-ID: <581164.patch.83ff12bf3cb2@nixpkgs.nixlore.dev>
In-Reply-To: <581164@nixpkgs.nixlore.dev>
References: <581164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581164/commits/83ff12bf3cb2b2c9ad1f3fa6399879e4d93f0c1c
X-GitHub-Login: kazuyaroz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/voiceio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vo/voiceio/package.nix b/pkgs/by-name/vo/voiceio/package.nix
index 82353ef4c19c..ba168f33508c 100644
--- a/pkgs/by-name/vo/voiceio/package.nix
+++ b/pkgs/by-name/vo/voiceio/package.nix
@@ -50,7 +50,7 @@ py.buildPythonApplication (finalAttrs: {
   src = fetchPypi {
     pname = "python-voiceio";
     inherit (finalAttrs) version;
-    hash = "sha256-453d71488ea97833e174d72ab112678a6cd0d4c67a588fd5f48b3040031f8763";
+    hash = "sha256-RT1xSI6peDPhdNcqsRJnimzQ1MZ6WI/V9IswQAMfh2M";
   };
 
   build-system = [
