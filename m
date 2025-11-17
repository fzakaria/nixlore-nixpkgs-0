From: "Pau Kailfer" <pau@kaifler.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] typespec: 1.4.0 -> 1.11.0
Date: Mon, 17 Nov 2025 12:37:44 +0000
Message-ID: <462567.patch.5b7c5c30e3c2@nixpkgs.nixlore.dev>
In-Reply-To: <462567@nixpkgs.nixlore.dev>
References: <462567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462567/commits/5b7c5c30e3c224a30bbe3eb1c9df6010b1a65060
X-GitHub-Login: PauKaifler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typespec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typespec/package.nix b/pkgs/by-name/ty/typespec/package.nix
index 0135c752b1ca..c1b435b85a5c 100644
--- a/pkgs/by-name/ty/typespec/package.nix
+++ b/pkgs/by-name/ty/typespec/package.nix
@@ -16,13 +16,13 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "typespec";
-  version = "1.4.0";
+  version = "1.11.0";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "typespec";
     tag = "typespec-stable@${finalAttrs.version}";
-    hash = "sha256-huyEQA+XhlGVxnxUzQH1aIZUE4EbCN6HakitzuDyR18=";
+    hash = "sha256-C9piEVcpry1SFNN3Y4z9C/3I1dRTorhemeYSvWFY91g=";
   };
 
   nativeBuildInputs = [
@@ -43,7 +43,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       postPatch
       ;
     fetcherVersion = 2;
-    hash = "sha256-ztig1B10cQQy+4XKZjwwlCxGenwcU+C28TfTWHqZ59Y=";
+    hash = "sha256-u4txEaK6lFnQQ4m5Scgp+GRPWfVr3G0pylLYcxa4184=";
   };
 
   postPatch = ''
