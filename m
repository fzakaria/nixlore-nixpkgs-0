From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] knope: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:36 +0000
Message-ID: <571730.patch.383eaa795213@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/383eaa79521300b348a2572a6d5c26c9e4568edc
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/knope/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/kn/knope/package.nix b/pkgs/by-name/kn/knope/package.nix
index aa64d12df1d8..e05c3b7f2339 100644
--- a/pkgs/by-name/kn/knope/package.nix
+++ b/pkgs/by-name/kn/knope/package.nix
@@ -33,7 +33,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   __structuredAttrs = true;
   doInstallCheck = true;
-  strictDeps = true;
 
   passthru.updateScript = nix-update-script {
     extraArgs = [
