From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sv-lang: 12.1 -> 12.2
Date: Mon, 30 Nov 2026 02:11:18 +0000
Message-ID: <595328.patch.4f879cb8ab89@nixpkgs.nixlore.dev>
In-Reply-To: <595328@nixpkgs.nixlore.dev>
References: <595328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595328/commits/4f879cb8ab899fc0348d311a4f0e0f4b7390e576
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/sv-lang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sv/sv-lang/package.nix b/pkgs/by-name/sv/sv-lang/package.nix
index 52131790d285..799369b81b65 100644
--- a/pkgs/by-name/sv/sv-lang/package.nix
+++ b/pkgs/by-name/sv/sv-lang/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sv-lang";
-  version = "12.1";
+  version = "12.2";
 
   src = fetchFromGitHub {
     owner = "MikePopoloski";
     repo = "slang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8WffLY3IhsCkiYUMfe2aZy1zzOqEBHX4MTMai2dZFI0=";
+    hash = "sha256-l0Me0m/x6iaRF8js8laWhqY3DarZdRDrG02wydzLegk=";
   };
 
   cmakeFlags = [
