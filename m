From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.labltk: add version 8.06.16 for OCaml 5.4
Date: Wed, 18 Mar 2026 19:30:01 +0000
Message-ID: <501113.patch.373d2673d82c@nixpkgs.nixlore.dev>
In-Reply-To: <501113@nixpkgs.nixlore.dev>
References: <501113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501113/commits/373d2673d82c10ab665eec4135f1bbae671556a6
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/labltk/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/ocaml-modules/labltk/default.nix b/pkgs/development/ocaml-modules/labltk/default.nix
index d70a334c2be7..c2fdfb535de9 100644
--- a/pkgs/development/ocaml-modules/labltk/default.nix
+++ b/pkgs/development/ocaml-modules/labltk/default.nix
@@ -51,6 +51,10 @@ let
       version = "8.06.15";
       sha256 = "sha256-I/y5qr5sasCtlrwxL/Lex79rg0o4tzDMBmQY7MdpU2w=";
     };
+    "5.4" = {
+      version = "8.06.16";
+      sha256 = "sha256-T+5x6nfxrJh4NEMCPFY/9AMug2oqxNl4CGw1lRy9ne4=";
+    };
   };
   param = {
     inherit stdenv;
