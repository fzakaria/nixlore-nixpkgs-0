From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opuslib-next: 1.3.0 -> 1.3.1
Date: Thu, 13 Aug 2026 23:16:05 +0000
Message-ID: <552469.patch.6dc8789db3a1@nixpkgs.nixlore.dev>
In-Reply-To: <552469@nixpkgs.nixlore.dev>
References: <552469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552469/commits/6dc8789db3a1fa28f7ae1b5974bcd7ad2dcdd099
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/opuslib-next/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/opuslib-next/default.nix b/pkgs/development/python-modules/opuslib-next/default.nix
index 3d4a30b96c0f..4d8fc0d3cdba 100644
--- a/pkgs/development/python-modules/opuslib-next/default.nix
+++ b/pkgs/development/python-modules/opuslib-next/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "opuslib-next";
-  version = "1.3.0";
+  version = "1.3.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
     owner = "kalicyh";
     repo = "opuslib-next";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rR1tsijKUBUH3bZZSISsx1JUO35TZevcTcfPtoQow/E=";
+    hash = "sha256-5pfv1wMqFuduoUn3HzVuygJdnpfTY/MdXhYZ5S83B2g=";
   };
 
   patches = [
