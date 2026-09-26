From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] musikcube: fix homepage
Date: Sat, 26 Sep 2026 10:25:18 +0000
Message-ID: <567137.patch.ad0ebd374867@nixpkgs.nixlore.dev>
In-Reply-To: <567137@nixpkgs.nixlore.dev>
References: <567137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567137/commits/ad0ebd374867531fe3f2fe72f62898b311e012e3
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musikcube/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/musikcube/package.nix b/pkgs/by-name/mu/musikcube/package.nix
index 1b5b833052c3..1b2435d2eace 100644
--- a/pkgs/by-name/mu/musikcube/package.nix
+++ b/pkgs/by-name/mu/musikcube/package.nix
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Terminal-based music player, library, and streaming audio server";
-    homepage = "https://musikcube.com/";
+    homepage = "https://github.com/clangen/musikcube";
     maintainers = with lib.maintainers; [
       aanderse
       afh
