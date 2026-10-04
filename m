From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itgmania: fix license
Date: Sun, 04 Oct 2026 10:45:39 +0000
Message-ID: <570123.patch.a791e49a7173@nixpkgs.nixlore.dev>
In-Reply-To: <570123@nixpkgs.nixlore.dev>
References: <570123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570123/commits/a791e49a7173e6b99a9c85a20296b5e588264b87
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/it/itgmania/unwrapped.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/it/itgmania/unwrapped.nix b/pkgs/by-name/it/itgmania/unwrapped.nix
index 6eced844d6a9..c299a7e3c951 100644
--- a/pkgs/by-name/it/itgmania/unwrapped.nix
+++ b/pkgs/by-name/it/itgmania/unwrapped.nix
@@ -89,7 +89,12 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.itgmania.com/";
     description = "Fork of StepMania 5.1, improved for the post-ITG community";
     platforms = lib.platforms.linux;
-    license = lib.licenses.mit;
+    license =
+      with lib.licenses;
+      AND [
+        gpl3Plus
+        cc-by-nc-40
+      ];
     maintainers = with lib.maintainers; [
       ftsimas
       maxwell-lt
