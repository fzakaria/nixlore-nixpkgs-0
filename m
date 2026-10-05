From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] calamares-nixos-extensions: remove obsolete homepage
Date: Mon, 05 Oct 2026 18:57:43 +0000
Message-ID: <570583.patch.c57779f246b3@nixpkgs.nixlore.dev>
In-Reply-To: <570583@nixpkgs.nixlore.dev>
References: <570583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570583/commits/c57779f246b38006fb3e7bba92c9af24c6ef5fd2
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calamares-nixos-extensions/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/package.nix b/pkgs/by-name/ca/calamares-nixos-extensions/package.nix
index e5f1fbb1746f..10d5c85fdedb 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/package.nix
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/package.nix
@@ -158,7 +158,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Calamares modules for NixOS";
-    homepage = "https://github.com/NixOS/calamares-nixos-extensions";
     license =
       with lib.licenses;
       [
