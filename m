From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bttf: adjust meta.description
Date: Thu, 28 May 2026 17:21:00 +0000
Message-ID: <525261.patch.451f9f558e8a@nixpkgs.nixlore.dev>
In-Reply-To: <525261@nixpkgs.nixlore.dev>
References: <525261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525261/commits/451f9f558e8a83f4c7194fb94384d62bc05fc40f
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bt/bttf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bt/bttf/package.nix b/pkgs/by-name/bt/bttf/package.nix
index 65d426a32dc4..94eb71eb8ec7 100644
--- a/pkgs/by-name/bt/bttf/package.nix
+++ b/pkgs/by-name/bt/bttf/package.nix
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
 
   meta = {
-    description = "Command line tool for datetime arithmetic, parsing, formatting and more. Replaces biff.";
+    description = "Command line tool for datetime arithmetic, parsing, formatting and more. Replacment for biff";
     homepage = "https://github.com/BurntSushi/bttf";
     changelog = "https://github.com/BurntSushi/bttf/releases/tag/${finalAttrs.src.tag}";
     license = with lib.licenses; [
