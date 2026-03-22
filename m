From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mpdscribble: add kybe236 as co-maintainer
Date: Sun, 22 Mar 2026 02:50:23 +0000
Message-ID: <502095.patch.9a8f9c1b04ae@nixpkgs.nixlore.dev>
In-Reply-To: <502095@nixpkgs.nixlore.dev>
References: <502095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502095/commits/9a8f9c1b04aec71cb0ea5e6dd4102e35258a7b84
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpdscribble/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpdscribble/package.nix b/pkgs/by-name/mp/mpdscribble/package.nix
index 435784a35f5b..1ec0d24c72d7 100644
--- a/pkgs/by-name/mp/mpdscribble/package.nix
+++ b/pkgs/by-name/mp/mpdscribble/package.nix
@@ -47,7 +47,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "MPD client which submits info about tracks being played to a scrobbler";
     homepage = "https://www.musicpd.org/clients/mpdscribble/";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.sohalt ];
+    maintainers = [
+      lib.maintainers.sohalt
+      lib.maintainers.kybe236
+    ];
     platforms = lib.platforms.unix;
     mainProgram = "mpdscribble";
   };
