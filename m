From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add capture group for version filtering
Date: Wed, 19 Nov 2025 03:40:49 +0000
Message-ID: <463076.patch.60bf19dd6430@nixpkgs.nixlore.dev>
In-Reply-To: <463076@nixpkgs.nixlore.dev>
References: <463076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463076/commits/60bf19dd6430e00e4ed27d29518dcf19af472e0a
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fish-lsp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/fish-lsp/package.nix b/pkgs/by-name/fi/fish-lsp/package.nix
index db890e335e36..adc8b7de4824 100644
--- a/pkgs/by-name/fi/fish-lsp/package.nix
+++ b/pkgs/by-name/fi/fish-lsp/package.nix
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
-      "v\\d+\\.\\d+\\.\\d+(?:-\\d+)?$"
+      "v(\\d+\\.\\d+\\.\\d+(?:-\\d+)?)$"
     ];
   };
 
