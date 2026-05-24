From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dontgo403: 1.0.2 -> 2.0.1
Date: Sun, 24 May 2026 18:23:34 +0000
Message-ID: <523709.patch.f6f091de9d70@nixpkgs.nixlore.dev>
In-Reply-To: <523709@nixpkgs.nixlore.dev>
References: <523709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523709/commits/f6f091de9d701e9d4f88085c67b7dc16f39654a1
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dontgo403/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/do/dontgo403/package.nix b/pkgs/by-name/do/dontgo403/package.nix
index b5e9a32b1fbe..e5ccc38ea060 100644
--- a/pkgs/by-name/do/dontgo403/package.nix
+++ b/pkgs/by-name/do/dontgo403/package.nix
@@ -6,22 +6,24 @@
 
 buildGoModule (finalAttrs: {
   pname = "dontgo403";
-  version = "1.0.2";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "devploit";
     repo = "dontgo403";
-    tag = finalAttrs.version;
-    hash = "sha256-qA1i8l2oBQQ5IF8ho3K2k+TAndUTFGwb2NfhyFqfKzU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AkzXTr46blM1WT89J+H0UlqAaix8Dme31i+ejTx2g1s=";
   };
 
-  vendorHash = "sha256-IGnTbuaQH8A6aKyahHMd2RyFRh4WxZ3Vx/A9V3uelRg=";
+  vendorHash = "sha256-zAkS0o+wOQLmCil7Lh7DIZCcHYiceb1KwiK/vkSYYwk=";
 
   ldflags = [
     "-w"
     "-s"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Tool to bypass 40X response codes";
     mainProgram = "nomore403";
