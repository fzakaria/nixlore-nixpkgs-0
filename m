From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kbld: 0.47.3 -> 0.49.1
Date: Wed, 19 Aug 2026 22:16:21 +0000
Message-ID: <554493.patch.fc61afac905f@nixpkgs.nixlore.dev>
In-Reply-To: <554493@nixpkgs.nixlore.dev>
References: <554493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554493/commits/fc61afac905f8404bb51e6c3f3c7bb55f4d7ff86
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kb/kbld/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kb/kbld/package.nix b/pkgs/by-name/kb/kbld/package.nix
index 01ad70b02fc2..038b658cdf69 100644
--- a/pkgs/by-name/kb/kbld/package.nix
+++ b/pkgs/by-name/kb/kbld/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "kbld";
-  version = "0.47.3";
+  version = "0.49.1";
 
   src = fetchFromGitHub {
     owner = "carvel-dev";
     repo = "kbld";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-BuISF6PmtFPHTYmByJ021WICGXVVc+ZNjxeb40J7exA=";
+    hash = "sha256-YjyBuB/CG/ocPOl2/P9fpXa1JTJPnRR5uRLyMbLrIJg=";
   };
 
   vendorHash = null;
