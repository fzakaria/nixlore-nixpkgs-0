From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nitrokey-app2: 2.3.3 -> 2.3.5
Date: Wed, 30 Jul 2025 16:53:32 +0000
Message-ID: <429642.patch.b58a96fdc823@nixpkgs.nixlore.dev>
In-Reply-To: <429642@nixpkgs.nixlore.dev>
References: <429642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429642/commits/b58a96fdc823ffcf7a2277e9e93c190951cdcd40
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Nitrokey/nitrokey-app2/releases/tag/v2.3.4
https://github.com/Nitrokey/nitrokey-app2/releases/tag/v2.3.5
---
 pkgs/tools/security/nitrokey-app2/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/nitrokey-app2/default.nix b/pkgs/tools/security/nitrokey-app2/default.nix
index a648aab3b7f0..377d212119f5 100644
--- a/pkgs/tools/security/nitrokey-app2/default.nix
+++ b/pkgs/tools/security/nitrokey-app2/default.nix
@@ -11,7 +11,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "nitrokey-app2";
-  version = "2.3.3";
+  version = "2.3.5";
   pyproject = true;
 
   disabled = python3.pythonOlder "3.9";
@@ -20,7 +20,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "Nitrokey";
     repo = "nitrokey-app2";
     tag = "v${version}";
-    hash = "sha256-BbgP4V0cIctY/oR4/1r1MprkIn+5oyHeFiOQQQ71mNU=";
+    hash = "sha256-zhTDr4GyE4jridK3ee8ae3v5behMbuo86q9WdrBVqQg=";
   };
 
   nativeBuildInputs = with python3.pkgs; [
@@ -56,7 +56,7 @@ python3.pkgs.buildPythonApplication rec {
   meta = with lib; {
     description = "This application allows to manage Nitrokey 3 devices";
     homepage = "https://github.com/Nitrokey/nitrokey-app2";
-    changelog = "https://github.com/Nitrokey/nitrokey-app2/releases/tag/v${version}";
+    changelog = "https://github.com/Nitrokey/nitrokey-app2/releases/tag/${src.tag}";
     license = licenses.asl20;
     maintainers = with maintainers; [
       _999eagle
