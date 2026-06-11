From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airwindows-lv2: 36.0 -> 38.0
Date: Thu, 11 Jun 2026 01:47:12 +0000
Message-ID: <530561.patch.af41cc496e0b@nixpkgs.nixlore.dev>
In-Reply-To: <530561@nixpkgs.nixlore.dev>
References: <530561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530561/commits/af41cc496e0bb5ca60e9af1c9da00d5786e6220c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airwindows-lv2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ai/airwindows-lv2/package.nix b/pkgs/by-name/ai/airwindows-lv2/package.nix
index 770eed7eced4..e560a960b294 100644
--- a/pkgs/by-name/ai/airwindows-lv2/package.nix
+++ b/pkgs/by-name/ai/airwindows-lv2/package.nix
@@ -10,12 +10,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "airwindows-lv2";
-  version = "36.0";
+  version = "38.0";
   src = fetchFromSourcehut {
     owner = "~hannes";
     repo = "airwindows-lv2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zlrh/PkpiZDVHbLLN+Hk3llX27ahvNKAZKn/T/57tOs=";
+    hash = "sha256-M54HGcU1LxvV+KwOlnvI8gxeMxnCQ+2yAH8BPBM4/eg=";
   };
 
   nativeBuildInputs = [
