From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rawtherapee: set meta.sourceProvenance
Date: Wed, 05 Aug 2026 17:39:49 +0000
Message-ID: <549607.patch.dbf73e2776e3@nixpkgs.nixlore.dev>
In-Reply-To: <549607@nixpkgs.nixlore.dev>
References: <549607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549607/commits/dbf73e2776e343125e1f079f4d723773693591e9
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rawtherapee/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ra/rawtherapee/package.nix b/pkgs/by-name/ra/rawtherapee/package.nix
index 5a683a54ad02..77eaadafbca6 100644
--- a/pkgs/by-name/ra/rawtherapee/package.nix
+++ b/pkgs/by-name/ra/rawtherapee/package.nix
@@ -141,6 +141,9 @@ stdenv.mkDerivation (finalAttrs: {
     description = "RAW converter and digital photo processing software";
     homepage = "http://www.rawtherapee.com/";
     license = lib.licenses.gpl3Plus;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+    ];
     maintainers = with lib.maintainers; [
       jcumming
       mahe
