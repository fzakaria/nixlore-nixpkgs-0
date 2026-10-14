From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kazam: fix license
Date: Wed, 14 Oct 2026 11:29:16 +0000
Message-ID: <573974.patch.b241b401fd43@nixpkgs.nixlore.dev>
In-Reply-To: <573974@nixpkgs.nixlore.dev>
References: <573974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573974/commits/b241b401fd4327d2d475f56648207d5ebb549ad4
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/ka/kazam/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/kazam/package.nix b/pkgs/by-name/ka/kazam/package.nix
index b3dc5d713009..7ea3ed84dd4e 100644
--- a/pkgs/by-name/ka/kazam/package.nix
+++ b/pkgs/by-name/ka/kazam/package.nix
@@ -76,7 +76,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     description = "Screencasting program created with design in mind";
     homepage = "https://github.com/niknah/kazam";
     changelog = "https://github.com/niknah/kazam/raw/${finalAttrs.src.rev}/NEWS";
-    license = lib.licenses.lgpl3;
+    license = with lib.licenses; [
+      gpl3Plus
+      gpl2Plus
+    ];
     platforms = lib.platforms.linux;
     maintainers = [ ];
     mainProgram = "kazam";
