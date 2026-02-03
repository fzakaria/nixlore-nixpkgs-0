From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf-language-server: 0.1.1 -> 0.1.2
Date: Tue, 03 Feb 2026 11:30:36 +0000
Message-ID: <486536.patch.32adbdc35dda@nixpkgs.nixlore.dev>
In-Reply-To: <486536@nixpkgs.nixlore.dev>
References: <486536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486536/commits/32adbdc35dda1a20bf42e533c3fd2592c6e98b75
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protobuf-language-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/protobuf-language-server/package.nix b/pkgs/by-name/pr/protobuf-language-server/package.nix
index 095e0c0fc021..f7ca19c3c2c7 100644
--- a/pkgs/by-name/pr/protobuf-language-server/package.nix
+++ b/pkgs/by-name/pr/protobuf-language-server/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "protobuf-language-server";
-  version = "0.1.1";
+  version = "0.1.2";
 
   src = fetchFromGitHub {
     owner = "lasorda";
     repo = "protobuf-language-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bDsvByXa2kH3DnvQpAq79XvwFg4gfhtOP2BpqA1LCI0=";
+    hash = "sha256-xaWcQMoahOVm6pAP8Y01fkSOuvuwS+aRFEb5ztbL3pk=";
   };
 
-  vendorHash = "sha256-dRria1zm5Jk7ScXh0HXeU686EmZcRrz5ZgnF0ca9aUQ=";
+  vendorHash = "sha256-4nTpKBe7ekJsfQf+P6edT/9Vp2SBYbKz1ITawD3bhkI=";
 
   # TestMethodsGen overwrites go-lsp/lsp/methods_gen.go with missing imports.
   # This causes other tests to break.
