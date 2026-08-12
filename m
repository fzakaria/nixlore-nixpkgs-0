From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miniupnpd: 2.3.10 -> 2.3.11
Date: Wed, 12 Aug 2026 13:08:48 +0000
Message-ID: <551879.patch.b55abf1ad95a@nixpkgs.nixlore.dev>
In-Reply-To: <551879@nixpkgs.nixlore.dev>
References: <551879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551879/commits/b55abf1ad95a9d20f67b467a50978e241800907f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miniupnpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/miniupnpd/package.nix b/pkgs/by-name/mi/miniupnpd/package.nix
index 866d90da10be..2ae2e77cc8b0 100644
--- a/pkgs/by-name/mi/miniupnpd/package.nix
+++ b/pkgs/by-name/mi/miniupnpd/package.nix
@@ -48,11 +48,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "miniupnpd";
-  version = "2.3.10";
+  version = "2.3.11";
 
   src = fetchurl {
     url = "https://miniupnp.tuxfamily.org/files/miniupnpd-${version}.tar.gz";
-    sha256 = "sha256-+cNO02MvtgzSSN1Yl72YR5oQOnVoiwVsovBp5oqzKYc=";
+    sha256 = "sha256-kZlLEn2nNbLJfxmZLjRCBkjA6MSs6KS8sFludoXEhng=";
   };
 
   buildInputs = [
