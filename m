From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] invoiceplane: 1.7.2.1 -> 1.7.2
Date: Mon, 12 Oct 2026 09:12:43 +0000
Message-ID: <573120.patch.5f62e5c5ade9@nixpkgs.nixlore.dev>
In-Reply-To: <573120@nixpkgs.nixlore.dev>
References: <573120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573120/commits/5f62e5c5ade94fabfededf8f99ac9480f2cba2a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/invoiceplane/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/invoiceplane/package.nix b/pkgs/by-name/in/invoiceplane/package.nix
index 7b815c457931..4313b3b505a8 100644
--- a/pkgs/by-name/in/invoiceplane/package.nix
+++ b/pkgs/by-name/in/invoiceplane/package.nix
@@ -22,7 +22,7 @@ in
 php.buildComposerProject2 (finalAttrs: {
   pname = "invoiceplane";
   # unstable-2026-09-28 version syntax not supported here
-  version = "1.7.2.1";
+  version = "1.7.2";
 
   src = fetchFromGitHub {
     owner = "InvoicePlane";
@@ -34,7 +34,7 @@ php.buildComposerProject2 (finalAttrs: {
   # Composer.lock validation currently fails for unknown reason
   composerStrictValidation = true;
 
-  vendorHash = "sha256-bkPoUd+u1wKM+CpbrbmD8lT6zyMKf/vx6km5kzo9s5Q=";
+  vendorHash = "sha256-BRNglvJMREFD9iHPqXycw1WYlxuV9fL8/Zoba2Z3p8w=";
 
   nativeBuildInputs = [
     yarnConfigHook
