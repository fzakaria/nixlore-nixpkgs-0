From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] python3Packages.openai-whisper: fix pname
Date: Wed, 17 Jun 2026 20:52:29 +0000
Message-ID: <532778.patch.152201b5f8e3@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/152201b5f8e3b1aeec5a371fbd9b11d31562455c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openai-whisper/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/openai-whisper/default.nix b/pkgs/development/python-modules/openai-whisper/default.nix
index 0fa011ac0a75..8ec856b23b72 100644
--- a/pkgs/development/python-modules/openai-whisper/default.nix
+++ b/pkgs/development/python-modules/openai-whisper/default.nix
@@ -27,7 +27,7 @@
 }:
 
 buildPythonPackage (finalAttrs: {
-  pname = "whisper";
+  pname = "openai-whisper";
   version = "20250625";
   pyproject = true;
   __structuredAttrs = true;
