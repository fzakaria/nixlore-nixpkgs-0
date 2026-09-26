From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/21] signify: fix homepage
Date: Sat, 26 Sep 2026 10:20:36 +0000
Message-ID: <567133.patch.43b02513c145@nixpkgs.nixlore.dev>
In-Reply-To: <567133@nixpkgs.nixlore.dev>
References: <567133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567133/commits/43b02513c1454c00ceedefc28e5bbd4508048ea4
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signify/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/signify/package.nix b/pkgs/by-name/si/signify/package.nix
index 22c68623fbd5..d7c290685fba 100644
--- a/pkgs/by-name/si/signify/package.nix
+++ b/pkgs/by-name/si/signify/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
       OpenBSDs signing tool, which uses the Ed25519 public key signature system
       for fast signing and verification of messages using small public keys.
     '';
-    homepage = "https://www.tedunangst.com/flak/post/signify";
+    homepage = "https://codeberg.org/aperezdc/signify";
     license = lib.licenses.isc;
     maintainers = [ lib.maintainers.rlupton20 ];
     platforms = lib.platforms.linux;
