From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] ocamlformat-mlx: remove minimalOcamlVersion
Date: Sun, 16 Aug 2026 07:19:58 +0000
Message-ID: <553241.patch.7504fecc91f9@nixpkgs.nixlore.dev>
In-Reply-To: <553241@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241/commits/7504fecc91f97c060b5129610d11c032ea07dbc3
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's mis-capitalised, and the earliest version of ocaml we have is 4.08
anyways.
---
 pkgs/development/ocaml-modules/ocamlformat-mlx/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/ocamlformat-mlx/default.nix b/pkgs/development/ocaml-modules/ocamlformat-mlx/default.nix
index 2ed0aa7a0acd..3eb1840b14a5 100644
--- a/pkgs/development/ocaml-modules/ocamlformat-mlx/default.nix
+++ b/pkgs/development/ocaml-modules/ocamlformat-mlx/default.nix
@@ -7,7 +7,6 @@
 }:
 buildDunePackage {
   pname = "ocamlformat-mlx";
-  minimalOcamlVersion = "4.08";
 
   inherit (ocamlformat-mlx-lib) version src meta;
 
