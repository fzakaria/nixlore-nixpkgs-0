From: "Henry-Hiles" <henry@henryhiles.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monophony: drop quadradical from maintainers
Date: Mon, 25 May 2026 17:41:59 +0000
Message-ID: <524113.patch.8d4f54dc5556@nixpkgs.nixlore.dev>
In-Reply-To: <524113@nixpkgs.nixlore.dev>
References: <524113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524113/commits/8d4f54dc55569a76b23a5bde42f4d905354b24bd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cb714a85ad073ef27ac07e4a07fe4db280b42379)
---
 pkgs/by-name/mo/monophony/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/mo/monophony/package.nix b/pkgs/by-name/mo/monophony/package.nix
index 95c026562553..53a4a945e085 100644
--- a/pkgs/by-name/mo/monophony/package.nix
+++ b/pkgs/by-name/mo/monophony/package.nix
@@ -74,7 +74,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     license = lib.licenses.bsd0;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
-      quadradical
       aleksana
     ];
     mainProgram = "monophony";
