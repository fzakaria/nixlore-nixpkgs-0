From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openswitcher: set switcher-control as main program
Date: Tue, 22 Jul 2025 19:57:42 +0000
Message-ID: <427551.patch.c967649486bb@nixpkgs.nixlore.dev>
In-Reply-To: <427551@nixpkgs.nixlore.dev>
References: <427551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427551/commits/c967649486bb66a07812aec8d7670d4af679cbc4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the interactive to discover, connect and control black matter
atem devices.
---
 pkgs/by-name/op/openswitcher/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/openswitcher/package.nix b/pkgs/by-name/op/openswitcher/package.nix
index 44c07c76db5c..ba978a2508f3 100644
--- a/pkgs/by-name/op/openswitcher/package.nix
+++ b/pkgs/by-name/op/openswitcher/package.nix
@@ -79,5 +79,6 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://openswitcher.org/";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ hexa ];
+    mainProgram = "switcher-control";
   };
 }
