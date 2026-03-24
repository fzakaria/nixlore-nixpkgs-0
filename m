From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] ocamlPackages.labltk: add version 8.06.16 for OCaml 5.4
Date: Tue, 24 Mar 2026 20:44:58 +0000
Message-ID: <503151.patch.b027650d9b9c@nixpkgs.nixlore.dev>
In-Reply-To: <503151@nixpkgs.nixlore.dev>
References: <503151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503151/commits/b027650d9b9c0b868bb582edac11375d709bb018
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 373d2673d82c10ab665eec4135f1bbae671556a6)
---
 pkgs/development/ocaml-modules/labltk/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/ocaml-modules/labltk/default.nix b/pkgs/development/ocaml-modules/labltk/default.nix
index 0782692d7713..8b9037a2f853 100644
--- a/pkgs/development/ocaml-modules/labltk/default.nix
+++ b/pkgs/development/ocaml-modules/labltk/default.nix
@@ -81,6 +81,10 @@ let
         version = "8.06.15";
         sha256 = "sha256-I/y5qr5sasCtlrwxL/Lex79rg0o4tzDMBmQY7MdpU2w=";
       };
+      "5.4" = mkNewParam {
+        version = "8.06.16";
+        sha256 = "sha256-T+5x6nfxrJh4NEMCPFY/9AMug2oqxNl4CGw1lRy9ne4=";
+      };
     };
   param =
     params.${lib.versions.majorMinor ocaml.version}
