From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] websocat: 1.14.1 -> 1.14.2
Date: Thu, 12 Nov 2026 09:59:57 +0000
Message-ID: <587103.patch.940edc607112@nixpkgs.nixlore.dev>
In-Reply-To: <587103@nixpkgs.nixlore.dev>
References: <587103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587103/commits/940edc607112445ca551da290b4f97abddae650c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/websocat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/websocat/package.nix b/pkgs/by-name/we/websocat/package.nix
index 7846c7511507..fe3571a08294 100644
--- a/pkgs/by-name/we/websocat/package.nix
+++ b/pkgs/by-name/we/websocat/package.nix
@@ -13,7 +13,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "websocat";
-  version = "1.14.1";
+  version = "1.14.2";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "vi";
     repo = "websocat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ukz7qM6yT6LCdUxew8KhwTeEuz3JF7LOsoHKGM9rBmQ=";
+    hash = "sha256-dPlnY63oKG+ZJsgkWM+OQTl+rqQaM0gKVEDbR6YKRAY=";
   };
 
-  cargoHash = "sha256-taG+oi+9eh6CnhS7wKSxEzLXOtvVhtLT1D3EuS4AwWY=";
+  cargoHash = "sha256-qfMheEKUrNFhbY360u1gRz4UZVvT1Ad6uL+UQDiuwhs=";
 
   nativeBuildInputs = [
     pkg-config
