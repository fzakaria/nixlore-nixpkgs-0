From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-policy-agent: 1.21.2 -> 1.23.0
Date: Wed, 11 Nov 2026 22:21:30 +0000
Message-ID: <586940.patch.a6995d863f5c@nixpkgs.nixlore.dev>
In-Reply-To: <586940@nixpkgs.nixlore.dev>
References: <586940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586940/commits/a6995d863f5c43c157948c6bca72e9d585b9024e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-policy-agent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/open-policy-agent/package.nix b/pkgs/by-name/op/open-policy-agent/package.nix
index e15924ef92dc..0a482ac88f39 100644
--- a/pkgs/by-name/op/open-policy-agent/package.nix
+++ b/pkgs/by-name/op/open-policy-agent/package.nix
@@ -14,7 +14,7 @@ assert
 
 buildGoModule (finalAttrs: {
   pname = "open-policy-agent";
-  version = "1.21.2";
+  version = "1.23.0";
 
   __structuredAttrs = true;
 
@@ -22,10 +22,10 @@ buildGoModule (finalAttrs: {
     owner = "open-policy-agent";
     repo = "opa";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4c6AZCTyOIj8NnzkjJg0PsSrrLPwaEwpOAWAyJbmKUI=";
+    hash = "sha256-cOuZlDz5WrvYCv5+a2wPBB5r3mUbbZtTFBJqGaX72LI=";
   };
 
-  vendorHash = "sha256-XH55Xf5ENmdOcvOzAOTIhU249rBB/D/44dJeZUKrprM=";
+  vendorHash = "sha256-wQO4imdxcN7BP4+si3dyxU0vsXkSzvvzK/oQmy81rik=";
 
   nativeBuildInputs = [ installShellFiles ];
 
