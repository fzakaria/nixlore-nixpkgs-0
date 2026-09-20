From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] regionset: fix homepage
Date: Sun, 20 Sep 2026 03:08:26 +0000
Message-ID: <565116.patch.70df6ad1ae93@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/70df6ad1ae93f0cda1defb65c68ac41078e32f7e
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/regionset/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/regionset/package.nix b/pkgs/by-name/re/regionset/package.nix
index 1c366fde1e2e..07044ed00997 100644
--- a/pkgs/by-name/re/regionset/package.nix
+++ b/pkgs/by-name/re/regionset/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
 
   meta = {
     inherit version;
-    homepage = "http://linvdr.org/projects/regionset/";
+    homepage = "https://manpages.debian.org/trixie/regionset/regionset.8.en.html";
     description = "Tool for changing the region code setting of DVD players";
     mainProgram = "regionset";
     license = lib.licenses.gpl2Plus;
