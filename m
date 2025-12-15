From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wxGTK32: 3.2.8.1 -> 3.2.9
Date: Mon, 15 Dec 2025 11:06:07 +0000
Message-ID: <471001.patch.50b18417b5c1@nixpkgs.nixlore.dev>
In-Reply-To: <471001@nixpkgs.nixlore.dev>
References: <471001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471001/commits/50b18417b5c1b7223e9275385a6e349357162212
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://raw.githubusercontent.com/wxWidgets/wxWidgets/v3.2.9/docs/changes.txt
---
 pkgs/by-name/wx/wxGTK32/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wx/wxGTK32/package.nix b/pkgs/by-name/wx/wxGTK32/package.nix
index 9a23dae9ff16..bc33af7fc265 100644
--- a/pkgs/by-name/wx/wxGTK32/package.nix
+++ b/pkgs/by-name/wx/wxGTK32/package.nix
@@ -47,13 +47,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "wxwidgets";
-  version = "3.2.8.1";
+  version = "3.2.9";
 
   src = fetchFromGitHub {
     owner = "wxWidgets";
     repo = "wxWidgets";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-aXI59oN5qqds6u2/6MI7BYLbFPy3Yrfn2FGTfxlPG7o=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mYMUW3FnFkKHDQXb/k9UosSiWCPW7OQn+/orwq4Q95k=";
   };
 
   nativeBuildInputs = [ pkg-config ];
