From: "Marin" <git@mar.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] age-plugin-tpm: doInstallCheck
Date: Mon, 26 Jan 2026 19:57:24 +0000
Message-ID: <484132.patch.411026066a61@nixpkgs.nixlore.dev>
In-Reply-To: <484132@nixpkgs.nixlore.dev>
References: <484132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484132/commits/411026066a61876af625ae7125d6c3c32634dd73
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/age-plugin-tpm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ag/age-plugin-tpm/package.nix b/pkgs/by-name/ag/age-plugin-tpm/package.nix
index 5798f66db3c0..38539056ecdd 100644
--- a/pkgs/by-name/ag/age-plugin-tpm/package.nix
+++ b/pkgs/by-name/ag/age-plugin-tpm/package.nix
@@ -30,6 +30,7 @@ buildGoModule (finalAttrs: {
     swtpm
   ];
   nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
   buildInputs = [
     openssl
