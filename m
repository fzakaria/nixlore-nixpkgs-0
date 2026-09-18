From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmaware: 2.8.1 -> 2.8.2
Date: Fri, 18 Sep 2026 21:16:30 +0000
Message-ID: <564716.patch.5774d4419ee7@nixpkgs.nixlore.dev>
In-Reply-To: <564716@nixpkgs.nixlore.dev>
References: <564716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564716/commits/5774d4419ee7c16a9740600880eeba35f421f845
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vm/vmaware/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vm/vmaware/package.nix b/pkgs/by-name/vm/vmaware/package.nix
index da682a1f2848..faa5018f1110 100644
--- a/pkgs/by-name/vm/vmaware/package.nix
+++ b/pkgs/by-name/vm/vmaware/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vmaware";
-  version = "2.8.1";
+  version = "2.8.2";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "NotRequiem";
     repo = "VMAware";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hSnN3GIowHbL+SEgsnx1jr7busZ9BPw38ODhSw9lw6I=";
+    hash = "sha256-vVB5DDzrxlrGwL+eYPGdvv3/ibYCKMFjj3+Q6UTheVA=";
   };
 
   nativeBuildInputs = [ cmake ];
