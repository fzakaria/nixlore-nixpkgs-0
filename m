From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpc: fix license
Date: Tue, 06 Oct 2026 21:00:47 +0000
Message-ID: <571051.patch.502bb8070414@nixpkgs.nixlore.dev>
In-Reply-To: <571051@nixpkgs.nixlore.dev>
References: <571051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571051/commits/502bb8070414793e54f2bdeeaa891d7beadc591f
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/cp/cpc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cp/cpc/package.nix b/pkgs/by-name/cp/cpc/package.nix
index 71879cb074f9..9bfb695cf640 100644
--- a/pkgs/by-name/cp/cpc/package.nix
+++ b/pkgs/by-name/cp/cpc/package.nix
@@ -21,7 +21,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "cpc";
     description = "Text calculator with support for units and conversion";
     homepage = "https://github.com/kasper9n/cpc";
-    license = lib.licenses.mit;
+    license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       s0me1newithhand7s
     ];
