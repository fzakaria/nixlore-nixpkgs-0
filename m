From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forgejo-cli: 0.6.0 -> 0.7.0
Date: Fri, 16 Oct 2026 12:49:26 +0000
Message-ID: <574833.patch.bbec0b22791c@nixpkgs.nixlore.dev>
In-Reply-To: <574833@nixpkgs.nixlore.dev>
References: <574833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574833/commits/bbec0b22791c51f6e75ef5b9f2212a8195101ca4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forgejo-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo-cli/package.nix b/pkgs/by-name/fo/forgejo-cli/package.nix
index 467f55d28cbc..4216ecd5fbdc 100644
--- a/pkgs/by-name/fo/forgejo-cli/package.nix
+++ b/pkgs/by-name/fo/forgejo-cli/package.nix
@@ -14,7 +14,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "forgejo-cli";
-  version = "0.6.0";
+  version = "0.7.0";
 
   __structuredAttrs = true;
 
@@ -22,10 +22,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "forgejo-contrib";
     repo = "forgejo-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XG7IPfl5yLToDQ+P0JkMxhfqsGd3cGWYCNrmlFf9j2Y=";
+    hash = "sha256-aZ74mE5AP1cwGPNgsIJw43SLK5wSB8OlEYEazEuDZ7c=";
   };
 
-  cargoHash = "sha256-+7WiOmYBjTMEsIGaqnMVTIHhzTpm8ObnljNXFnDazhI=";
+  cargoHash = "sha256-8SM2aqws/Q2ynf2IlUj7NBrVA4AaVrDeZ7+WtoHXfk0=";
 
   nativeBuildInputs = [
     pkg-config
@@ -46,7 +46,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   # The `grep -v ...` in the completion commands below mitigate a forgejo-cli issue
-  # that, as of forgejo-cli 0.6.0, causes the `completion` command to output extra text.
+  # that, as of forgejo-cli 0.7.0, causes the `completion` command to output extra text.
   # see: https://codeberg.org/forgejo-contrib/forgejo-cli/issues/629
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd fj \
