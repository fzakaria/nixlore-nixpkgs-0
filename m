From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k3sup: 0.13.13 -> 0.13.14
Date: Mon, 16 Nov 2026 14:32:52 +0000
Message-ID: <589049.patch.b7455bf948cf@nixpkgs.nixlore.dev>
In-Reply-To: <589049@nixpkgs.nixlore.dev>
References: <589049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589049/commits/b7455bf948cfecdfe649f2ef57778912ae88dd3f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/k3/k3sup/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/k3/k3sup/package.nix b/pkgs/by-name/k3/k3sup/package.nix
index 712983cc5460..67777b2e5287 100644
--- a/pkgs/by-name/k3/k3sup/package.nix
+++ b/pkgs/by-name/k3/k3sup/package.nix
@@ -11,7 +11,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "k3sup";
-  version = "0.13.13";
+  version = "0.13.14";
 
   __structuredAttrs = true;
 
@@ -19,7 +19,7 @@ buildGoModule (finalAttrs: {
     owner = "alexellis";
     repo = "k3sup";
     tag = finalAttrs.version;
-    hash = "sha256-6S8PMIRITXbS5fFexCBEekVDZwTvZ4bN9sanjiDY39M=";
+    hash = "sha256-DzGW214/bOY21jbRGU2+ah1dI8OJ16TRdPyvqW5LMus=";
   };
 
   nativeBuildInputs = [
