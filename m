From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] extract-dtb: unset meta.platforms
Date: Sun, 01 Feb 2026 14:32:17 +0000
Message-ID: <485945.patch.3e8a691a57c1@nixpkgs.nixlore.dev>
In-Reply-To: <485945@nixpkgs.nixlore.dev>
References: <485945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485945/commits/3e8a691a57c1ced081b29e041d88ac3c79bc5010
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/ex/extract-dtb/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ex/extract-dtb/package.nix b/pkgs/by-name/ex/extract-dtb/package.nix
index 7ad5f6eaf399..7c726b7f2d94 100644
--- a/pkgs/by-name/ex/extract-dtb/package.nix
+++ b/pkgs/by-name/ex/extract-dtb/package.nix
@@ -23,7 +23,6 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://github.com/PabloCastellano/extract-dtb";
     changelog = "https://github.com/PabloCastellano/extract-dtb/releases/tag/${version}";
     license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ ungeskriptet ];
     mainProgram = "extract-dtb";
   };
