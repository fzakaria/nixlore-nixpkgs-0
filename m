From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dsview: add meta.mainDarwinApp
Date: Sat, 03 Oct 2026 14:21:28 +0000
Message-ID: <569850.patch.d6bbd68a921b@nixpkgs.nixlore.dev>
In-Reply-To: <569850@nixpkgs.nixlore.dev>
References: <569850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569850/commits/d6bbd68a921b9b871562557cdad8b11a18da405c
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dsview/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ds/dsview/package.nix b/pkgs/by-name/ds/dsview/package.nix
index 20f0fc1ae928..939193198248 100644
--- a/pkgs/by-name/ds/dsview/package.nix
+++ b/pkgs/by-name/ds/dsview/package.nix
@@ -57,6 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "GUI program for supporting various instruments from DreamSourceLab, including logic analyzer, oscilloscope, etc";
     mainProgram = "DSView";
+    mainDarwinApp = "DSView.app";
     homepage = "https://www.dreamsourcelab.com/";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.unix;
