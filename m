From: "Michael Livshin" <mlivshin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.astral-sh.ty: init at 2026.14.0
Date: Wed, 18 Feb 2026 14:11:26 +0000
Message-ID: <491775.patch.f0574cb4c982@nixpkgs.nixlore.dev>
In-Reply-To: <491775@nixpkgs.nixlore.dev>
References: <491775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491775/commits/f0574cb4c9828f016ae0d230575a573d4224b6d8
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix        | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 9cdacea547cd..4f2c7748a6e7 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -392,6 +392,22 @@ let
         };
       };
 
+      astral-sh.ty = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "ty";
+          publisher = "astral-sh";
+          version = "2026.14.0";
+          hash = "sha256-I/D5VHnLjDmJWB6pJbLBk3DFIYpuqr3jQTRgHP59d6A=";
+        };
+        meta = {
+          description = "A Visual Studio Code extension for ty, an extremely fast Python type checker and language server, written in Rust";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=astral-sh.ty";
+          homepage = "https://github.com/asdine/vscode-cue";
+          license = lib.licenses.mit;
+          maintainers = [ ];
+        };
+      };
+
       astro-build.astro-vscode = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "astro-vscode";
