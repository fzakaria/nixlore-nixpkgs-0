From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nedit: 5.8 -> 5.8.1
Date: Sat, 28 Nov 2026 13:08:33 +0000
Message-ID: <594564.patch.abbd0eadc67a@nixpkgs.nixlore.dev>
In-Reply-To: <594564@nixpkgs.nixlore.dev>
References: <594564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594564/commits/abbd0eadc67a0f6ad45232c7e46054010088b9eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nedit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nedit/package.nix b/pkgs/by-name/ne/nedit/package.nix
index fce42db7de94..bb028a082b7e 100644
--- a/pkgs/by-name/ne/nedit/package.nix
+++ b/pkgs/by-name/ne/nedit/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nedit";
-  version = "5.8";
+  version = "5.8.1";
 
   src = fetchurl {
     url = "mirror://sourceforge/nedit/nedit-source/nedit-${finalAttrs.version}-src.tar.gz";
-    sha256 = "sha256-WFGqclLa2VIIRSkXNkAjJWLexKfEQCCfGW1T1KWoB00=";
+    sha256 = "sha256-F9TjgzxwZr6mvjrOWxVj15mp60jYYwxG2Lzvuu1J108=";
   };
 
   hardeningDisable = [ "format" ];
