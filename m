From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] meerk40t: remove hexa from maintainers
Date: Wed, 17 Dec 2025 14:48:26 +0000
Message-ID: <471686.patch.204e04339cca@nixpkgs.nixlore.dev>
In-Reply-To: <471686@nixpkgs.nixlore.dev>
References: <471686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471686/commits/204e04339ccad3be0f19a2491f74984c4b6b8087
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meerk40t/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/me/meerk40t/package.nix b/pkgs/by-name/me/meerk40t/package.nix
index ee05c2862b23..015f8f9b5c74 100644
--- a/pkgs/by-name/me/meerk40t/package.nix
+++ b/pkgs/by-name/me/meerk40t/package.nix
@@ -81,6 +81,5 @@ python3Packages.buildPythonApplication rec {
     mainProgram = "meerk40t";
     homepage = "https://github.com/meerk40t/meerk40t";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ hexa ];
   };
 }
