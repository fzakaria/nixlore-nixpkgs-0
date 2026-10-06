From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silver-platter: 0.8.4 -> 0.8.7
Date: Tue, 06 Oct 2026 19:23:58 +0000
Message-ID: <570986.patch.b5fe8129523c@nixpkgs.nixlore.dev>
In-Reply-To: <570986@nixpkgs.nixlore.dev>
References: <570986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570986/commits/b5fe8129523c11a98ad8b06ddf077ed754c02097
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/silver-platter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/silver-platter/package.nix b/pkgs/by-name/si/silver-platter/package.nix
index e57a94b423b7..2c37f6499fa5 100644
--- a/pkgs/by-name/si/silver-platter/package.nix
+++ b/pkgs/by-name/si/silver-platter/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "silver-platter";
-  version = "0.8.4";
+  version = "0.8.7";
 
   src = fetchFromGitHub {
     owner = "jelmer";
     repo = "silver-platter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KafDAd457Kp2SK9ZCmslaTMd6Wx45fszQ0tzuqInT+o=";
+    hash = "sha256-7N7ZpFhhsCIlFMs56OqBHHHCqHmo+7QOabsgcQeBFu0=";
   };
 
-  cargoHash = "sha256-j+zKH4ZLYdaJnHp2vU1yZXEx0k17dwb7iZmC2najFPk=";
+  cargoHash = "sha256-f6sBEaN7ay/lWbiWVl5AppcdrcxpuJd2MzqUibv6MGI=";
 
   buildInputs = [
     python3
