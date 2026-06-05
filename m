From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] bluez: add `man` output
Date: Fri, 05 Jun 2026 03:45:03 +0000
Message-ID: <528207.patch.697f603c0953@nixpkgs.nixlore.dev>
In-Reply-To: <528207@nixpkgs.nixlore.dev>
References: <528207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528207/commits/697f603c09532dcdc353d0bcfeb1b29e6a9ec540
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluez/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
index 20a9bcce09da..6aba162034e5 100644
--- a/pkgs/by-name/bl/bluez/package.nix
+++ b/pkgs/by-name/bl/bluez/package.nix
@@ -71,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
   outputs = [
     "out"
     "dev"
+    "man"
   ]
   ++ lib.optional installTests "test";
 
