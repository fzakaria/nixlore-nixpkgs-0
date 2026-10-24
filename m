From: "Subhrajyoti Sen" <subhrajyoti12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kotlin: 2.4.20 -> 2.4.21
Date: Sat, 24 Oct 2026 15:50:46 +0000
Message-ID: <578358.patch.d5cc2eef62f8@nixpkgs.nixlore.dev>
In-Reply-To: <578358@nixpkgs.nixlore.dev>
References: <578358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578358/commits/d5cc2eef62f88dd4d32019912f3aa7c4b7857969
X-GitHub-Login: SubhrajyotiSen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kotlin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/kotlin/package.nix b/pkgs/by-name/ko/kotlin/package.nix
index c2fcba3b7b16..38d43bc24260 100644
--- a/pkgs/by-name/ko/kotlin/package.nix
+++ b/pkgs/by-name/ko/kotlin/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kotlin";
-  version = "2.4.20";
+  version = "2.4.21";
 
   src = fetchurl {
     url = "https://github.com/JetBrains/kotlin/releases/download/v${finalAttrs.version}/kotlin-compiler-${finalAttrs.version}.zip";
-    sha256 = "sha256-WenKdMeQTvLBIrEhFJN2c8zOaN6CCmY/DtZsz4eZ4Lc=";
+    sha256 = "sha256-fMFA522vQWoEJKVVf5mv18qJ69Rj6hEBJh4+AcM+dc0=";
   };
 
   propagatedBuildInputs = [ jre ];
