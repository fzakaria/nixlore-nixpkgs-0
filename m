From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] mkp224o: fix homepage
Date: Fri, 25 Sep 2026 22:33:48 +0000
Message-ID: <566989.patch.d9c74a281926@nixpkgs.nixlore.dev>
In-Reply-To: <566989@nixpkgs.nixlore.dev>
References: <566989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566989/commits/d9c74a2819265c6f4ac5fac5e6a95c0f2f090551
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mkp224o/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mk/mkp224o/package.nix b/pkgs/by-name/mk/mkp224o/package.nix
index e9e32193ed74..671917201b64 100644
--- a/pkgs/by-name/mk/mkp224o/package.nix
+++ b/pkgs/by-name/mk/mkp224o/package.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Vanity address generator for tor onion v3 (ed25519) hidden services";
-    homepage = "http://cathug2kyi4ilneggumrenayhuhsvrgn6qv2y47bgeet42iivkpynqad.onion/";
+    homepage = "https://github.com/cathugger/mkp224o";
     license = lib.licenses.cc0;
     platforms = lib.platforms.unix;
     maintainers = [ ];
