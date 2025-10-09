From: "Pau Kailfer" <pau@kaifler.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] typespec: 1.4.0 -> 1.5.0
Date: Thu, 09 Oct 2025 08:08:34 +0000
Message-ID: <450209.patch.ee99e0688fdb@nixpkgs.nixlore.dev>
In-Reply-To: <450209@nixpkgs.nixlore.dev>
References: <450209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450209/commits/ee99e0688fdbefb9f029d93f6957b1290a617b0d
X-GitHub-Login: PauKaifler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typespec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typespec/package.nix b/pkgs/by-name/ty/typespec/package.nix
index 0135c752b1ca..058071a5f056 100644
--- a/pkgs/by-name/ty/typespec/package.nix
+++ b/pkgs/by-name/ty/typespec/package.nix
@@ -16,13 +16,13 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "typespec";
-  version = "1.4.0";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "typespec";
     tag = "typespec-stable@${finalAttrs.version}";
-    hash = "sha256-huyEQA+XhlGVxnxUzQH1aIZUE4EbCN6HakitzuDyR18=";
+    hash = "sha256-tVFkS5DFP2a9Ib8ntwDRZdYDw6G0IrAd0B2RO2brC4Y=";
   };
 
   nativeBuildInputs = [
@@ -43,7 +43,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       postPatch
       ;
     fetcherVersion = 2;
-    hash = "sha256-ztig1B10cQQy+4XKZjwwlCxGenwcU+C28TfTWHqZ59Y=";
+    hash = "sha256-7YUlEiVE2xfwq0OQ52LEn4GrKTCASKPh4A0QzWyD6zg=";
   };
 
   postPatch = ''
