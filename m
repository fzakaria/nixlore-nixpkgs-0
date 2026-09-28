From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owocr: fix license
Date: Mon, 28 Sep 2026 17:54:00 +0000
Message-ID: <567963.patch.9c03d8006975@nixpkgs.nixlore.dev>
In-Reply-To: <567963@nixpkgs.nixlore.dev>
References: <567963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567963/commits/9c03d8006975a3975a96a48b3c8d26553229cb52
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/ow/owocr/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ow/owocr/package.nix b/pkgs/by-name/ow/owocr/package.nix
index fed2260b6573..3f976a578e98 100644
--- a/pkgs/by-name/ow/owocr/package.nix
+++ b/pkgs/by-name/ow/owocr/package.nix
@@ -64,7 +64,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     description = "Optical character recognition for Japanese text";
     homepage = "https://github.com/AuroraWright/owocr";
     changelog = "https://github.com/AuroraWright/owocr/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
+    license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ sigmanificient ];
     mainProgram = "owocr";
   };
