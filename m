From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] zsh: license is mit-modern
Date: Sat, 04 Oct 2025 14:58:38 +0000
Message-ID: <448555.patch.9cb0b28b9b7b@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/9cb0b28b9b7b12328bb806f27f656d1099b1b3b1
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zs/zsh/package.nix b/pkgs/by-name/zs/zsh/package.nix
index 29ed6e6c78f5..5db470dc4b25 100644
--- a/pkgs/by-name/zs/zsh/package.nix
+++ b/pkgs/by-name/zs/zsh/package.nix
@@ -182,7 +182,7 @@ stdenv.mkDerivation {
       completion, shell functions (with autoloading), a history mechanism, and
       a host of other features.
     '';
-    license = "MIT-like";
+    license = lib.licenses.mit-modern;
     homepage = "https://www.zsh.org/";
     maintainers = with lib.maintainers; [
       pSub
