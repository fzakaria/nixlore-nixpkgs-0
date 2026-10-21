From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocket-tts: 4.0.0 -> 4.0.1
Date: Wed, 21 Oct 2026 13:55:32 +0000
Message-ID: <576850.patch.dff6367c3355@nixpkgs.nixlore.dev>
In-Reply-To: <576850@nixpkgs.nixlore.dev>
References: <576850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576850/commits/dff6367c335568820c418e04f94adebdbf9bbdb7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kyutai-labs/pocket-tts/compare/v4.0.0...v4.0.1

Changelog: https://github.com/kyutai-labs/pocket-tts/releases/tag/v4.0.1
---
 pkgs/development/python-modules/pocket-tts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pocket-tts/default.nix b/pkgs/development/python-modules/pocket-tts/default.nix
index 3286b3762c2e..202a4c370a52 100644
--- a/pkgs/development/python-modules/pocket-tts/default.nix
+++ b/pkgs/development/python-modules/pocket-tts/default.nix
@@ -30,7 +30,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pocket-tts";
-  version = "4.0.0";
+  version = "4.0.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -38,7 +38,7 @@ buildPythonPackage (finalAttrs: {
     owner = "kyutai-labs";
     repo = "pocket-tts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Qob5nhbwvepGijEJeS5k2z8t4sMFNz4qufyMhNkii1Q=";
+    hash = "sha256-wSYp4wcqMYkqpWjN/X7gePlPWf63VSAsAAF4LOckDTw=";
   };
 
   build-system = [
