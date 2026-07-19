From: "Andrew Zah" <zah@andrewzah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2rayn: add andrewzah as maintainer
Date: Sun, 19 Jul 2026 03:30:50 +0000
Message-ID: <543406.patch.0b039838a8bb@nixpkgs.nixlore.dev>
In-Reply-To: <543406@nixpkgs.nixlore.dev>
References: <543406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543406/commits/0b039838a8bb8082f9b1b4be57fb3188dd489e52
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v2/v2rayn/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/v2/v2rayn/package.nix b/pkgs/by-name/v2/v2rayn/package.nix
index e5a704b42dc5..8650a36cf990 100644
--- a/pkgs/by-name/v2/v2rayn/package.nix
+++ b/pkgs/by-name/v2/v2rayn/package.nix
@@ -112,7 +112,7 @@ buildDotnetModule (finalAttrs: {
     homepage = "https://github.com/2dust/v2rayN";
     mainProgram = "v2rayN";
     license = lib.licenses.gpl3Plus;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ andrewzah ];
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
