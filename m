From: =?utf-8?q?Ila=C3=AF_Deutel?= <root@ilai.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] vscode-extensions.jjk.jjk: 0.9.3 -> 0.10.0
Date: Sun, 05 Apr 2026 16:59:49 +0000
Message-ID: <506999.patch.b7b7779a38c6@nixpkgs.nixlore.dev>
In-Reply-To: <506999@nixpkgs.nixlore.dev>
References: <506999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506999/commits/b7b7779a38c643fa417369ad126e765310b8e630
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/jjk.jjk/default.nix             | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/jjk.jjk/default.nix b/pkgs/applications/editors/vscode/extensions/jjk.jjk/default.nix
index 798d76ebe0bf..57db46721887 100644
--- a/pkgs/applications/editors/vscode/extensions/jjk.jjk/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/jjk.jjk/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "jjk";
     publisher = "jjk";
-    version = "0.9.3";
-    hash = "sha256-wkHMZTLi3dDV6JQdfJ4hI5uwGAlCmKwg+v8Z9RMU1wU=";
+    version = "0.10.0";
+    hash = "sha256-mzsujU3fil3z3yDxpecaOpbXX1K8oh+6dfx/rbOwFYs=";
   };
   meta = {
     changelog = "https://github.com/keanemind/jjk/releases";
