From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pmbootstrap: add myself as maintainer
Date: Tue, 16 Dec 2025 17:48:08 +0000
Message-ID: <471412.patch.c16985a57e90@nixpkgs.nixlore.dev>
In-Reply-To: <471412@nixpkgs.nixlore.dev>
References: <471412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471412/commits/c16985a57e902fd7506cd991c4a01cd20cd1ddb6
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have contributed to postmarketOS in the past and would like to
maintain this package as well.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/pm/pmbootstrap/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pm/pmbootstrap/package.nix b/pkgs/by-name/pm/pmbootstrap/package.nix
index 6d3fb3425a21..cacb413cb856 100644
--- a/pkgs/by-name/pm/pmbootstrap/package.nix
+++ b/pkgs/by-name/pm/pmbootstrap/package.nix
@@ -84,6 +84,7 @@ python3Packages.buildPythonApplication rec {
     maintainers = with lib.maintainers; [
       onny
       lucasew
+      ungeskriptet
     ];
     mainProgram = "pmbootstrap";
   };
