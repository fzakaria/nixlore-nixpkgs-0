From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ark-pixel-font: fix license
Date: Thu, 05 Nov 2026 10:38:25 +0000
Message-ID: <583567.patch.40b9f964068a@nixpkgs.nixlore.dev>
In-Reply-To: <583567@nixpkgs.nixlore.dev>
References: <583567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583567/commits/40b9f964068a2da560c688a70251a35af8de8eed
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/ar/ark-pixel-font/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/ark-pixel-font/package.nix b/pkgs/by-name/ar/ark-pixel-font/package.nix
index e458a9c6ca95..bd5557749694 100644
--- a/pkgs/by-name/ar/ark-pixel-font/package.nix
+++ b/pkgs/by-name/ar/ark-pixel-font/package.nix
@@ -57,7 +57,12 @@ python3Packages.buildPythonApplication rec {
   meta = {
     description = "Open source pan-CJK pixel font";
     homepage = "https://ark-pixel-font.takwolf.com/";
-    license = lib.licenses.ofl;
+    license =
+      with lib.licenses;
+      AND [
+        ofl
+        mit
+      ];
     maintainers = with lib.maintainers; [ h7x4 ];
     platforms = lib.platforms.all;
   };
