From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemctl-tui: 0.4.1 -> 0.5.0
Date: Thu, 29 Jan 2026 07:51:08 +0000
Message-ID: <484984.patch.9403b7990ed1@nixpkgs.nixlore.dev>
In-Reply-To: <484984@nixpkgs.nixlore.dev>
References: <484984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484984/commits/9403b7990ed163cb3cf2766c4ac3097bf5208b9c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rgwood/systemctl-tui/compare/v0.4.1...v0.5.0

Changelog: https://github.com/rgwood/systemctl-tui/releases/tag/v0.5.0
---
 pkgs/by-name/sy/systemctl-tui/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sy/systemctl-tui/package.nix b/pkgs/by-name/sy/systemctl-tui/package.nix
index 71a5c27e8947..46355149f1c7 100644
--- a/pkgs/by-name/sy/systemctl-tui/package.nix
+++ b/pkgs/by-name/sy/systemctl-tui/package.nix
@@ -8,17 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "systemctl-tui";
-  version = "0.4.1";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "rgwood";
     repo = "systemctl-tui";
-    # https://github.com/rgwood/systemctl-tui/issues/68#issuecomment-3735677971
-    tag = "v${finalAttrs.version}-take2";
-    hash = "sha256-6SN8c8gDVsvFFyrcFjdO70pJpVxWG/AbdB6V4mM5Q5Y=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qm5CcBry1Cls/neZz4Q4jdNjN3vr3pdV0X7KWW0qP70=";
   };
 
-  cargoHash = "sha256-4VlKJUxmxC1dIZYsUMLhNzOJTYacpddlKZUSwjKlzJ8=";
+  cargoHash = "sha256-0wR8AaGfIlsQbYzwCI4xEGZ+tu1ETHRJ8VlLT5shkOk=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
