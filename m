From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kmetronome: 1.4.1 -> 1.4.2
Date: Mon, 09 Nov 2026 12:32:21 +0000
Message-ID: <585426.patch.005c2406940b@nixpkgs.nixlore.dev>
In-Reply-To: <585426@nixpkgs.nixlore.dev>
References: <585426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585426/commits/005c2406940b52798ed902d51bced2aba139ab49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/km/kmetronome/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/km/kmetronome/package.nix b/pkgs/by-name/km/kmetronome/package.nix
index ab67f25eadc9..d100d140c5ef 100644
--- a/pkgs/by-name/km/kmetronome/package.nix
+++ b/pkgs/by-name/km/kmetronome/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kmetronome";
-  version = "1.4.1";
+  version = "1.4.2";
 
   src = fetchurl {
     url = "mirror://sourceforge/kmetronome/${finalAttrs.version}/kmetronome-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-FJVmSMu0KDoq8DHRxxGyHQQflPCvH1h+WdsV9wcPAPA=";
+    hash = "sha256-ipWDhktU6D1d0A9TZPxB12TFdF8XyPIJtnAw/ULt0So=";
   };
 
   nativeBuildInputs = [
