From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vwifi: 7.1 -> 7.1.1
Date: Sun, 15 Nov 2026 12:42:02 +0000
Message-ID: <588582.patch.7e434edd52e7@nixpkgs.nixlore.dev>
In-Reply-To: <588582@nixpkgs.nixlore.dev>
References: <588582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588582/commits/7e434edd52e744a837e3f91a95a2ecac0b5fb2bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vw/vwifi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vw/vwifi/package.nix b/pkgs/by-name/vw/vwifi/package.nix
index 2cf892b21ced..75e95b0522ff 100644
--- a/pkgs/by-name/vw/vwifi/package.nix
+++ b/pkgs/by-name/vw/vwifi/package.nix
@@ -8,12 +8,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "vwifi";
-  version = "7.1";
+  version = "7.1.1";
   src = fetchFromGitHub {
     owner = "Raizo62";
     repo = "vwifi";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ed7MLPLdKIK9e4EQq83GwKWiOX3tNJShiFdnNgFGj7Q=";
+    hash = "sha256-aEesXT1psxInT5S4yQmyHhRYOZNjq+BDKoltuJJ259c=";
   };
 
   buildInputs = [
