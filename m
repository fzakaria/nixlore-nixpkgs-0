From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lis: 2.1.16 -> 2.1.20
Date: Fri, 30 Oct 2026 17:21:52 +0000
Message-ID: <581058.patch.8855c4c8057f@nixpkgs.nixlore.dev>
In-Reply-To: <581058@nixpkgs.nixlore.dev>
References: <581058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581058/commits/8855c4c8057f3dbfdd82d4a8e0ff28f20227dd84
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lis/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lis/package.nix b/pkgs/by-name/li/lis/package.nix
index 360e51d32e1f..85d1de909426 100644
--- a/pkgs/by-name/li/lis/package.nix
+++ b/pkgs/by-name/li/lis/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lis";
-  version = "2.1.16";
+  version = "2.1.20";
 
   src = fetchzip {
     url = "https://www.ssisc.org/lis/dl/lis-${finalAttrs.version}.zip";
-    hash = "sha256-0SBsw4hhwgXGELG9YjeREMFJ9U7hn9NAzXrtdgYrZXU=";
+    hash = "sha256-Odq+pTlBya52FZ6ro8ZFBTzVMXkAA0GmgRW2W1JAGh8=";
   };
 
   enableParallelBuilding = true;
