From: "Bryan Honof" <bryanhonof@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] oterm: allow newer versions of fastmcp dependency
Date: Sun, 03 Aug 2025 14:40:14 +0000
Message-ID: <430657.patch.da04402dc0c2@nixpkgs.nixlore.dev>
In-Reply-To: <430657@nixpkgs.nixlore.dev>
References: <430657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430657/commits/da04402dc0c2eec1f00ef8d3c4f5d065cca6dc76
X-GitHub-Login: fcodes0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We package a newer version of fastmcp already, but upstream seems to be limiting
it to 2.9.
---
 pkgs/by-name/ot/oterm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ot/oterm/package.nix b/pkgs/by-name/ot/oterm/package.nix
index 60575cd030e0..ff09474e8a53 100644
--- a/pkgs/by-name/ot/oterm/package.nix
+++ b/pkgs/by-name/ot/oterm/package.nix
@@ -29,6 +29,7 @@ python3Packages.buildPythonApplication rec {
     "pydantic"
     "textual"
     "typer"
+    "fastmcp"
   ];
 
   build-system = with python3Packages; [ hatchling ];
