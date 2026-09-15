From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mate-control-center: 1.28.1 -> 1.28.2
Date: Tue, 15 Sep 2026 11:34:35 +0000
Message-ID: <563553.patch.e56e32ce7ec3@nixpkgs.nixlore.dev>
In-Reply-To: <563553@nixpkgs.nixlore.dev>
References: <563553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563553/commits/e56e32ce7ec31c9bb9b1f1d8698ce77ac07af4e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mate-control-center/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mate-control-center/package.nix b/pkgs/by-name/ma/mate-control-center/package.nix
index 44036743da0b..f4f24171785b 100644
--- a/pkgs/by-name/ma/mate-control-center/package.nix
+++ b/pkgs/by-name/ma/mate-control-center/package.nix
@@ -38,13 +38,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mate-control-center";
-  version = "1.28.1";
+  version = "1.28.2";
 
   src = fetchFromGitHub {
     owner = "mate-desktop";
     repo = "mate-control-center";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rsEu3Ig6GxqPOvAFOXhkEoXM+etyjWpQWHGOsA+myJs=";
+    hash = "sha256-gBU8/P7Mopm1hDEQJCg/J6UbgzlMH5repDqmqglRFj8=";
   };
 
   nativeBuildInputs = [
