From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supermariowar: 2024-unstable-2025-06-18 -> 2025-unstable-2026-02-18
Date: Thu, 19 Feb 2026 08:52:16 +0000
Message-ID: <492018.patch.b37a2e4ad14e@nixpkgs.nixlore.dev>
In-Reply-To: <492018@nixpkgs.nixlore.dev>
References: <492018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492018/commits/b37a2e4ad14e225de1737bf6d53d37a736b110de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supermariowar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/supermariowar/package.nix b/pkgs/by-name/su/supermariowar/package.nix
index 507b94324f89..8525e18149e0 100644
--- a/pkgs/by-name/su/supermariowar/package.nix
+++ b/pkgs/by-name/su/supermariowar/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "supermariowar";
-  version = "2024-unstable-2025-06-18";
+  version = "2025-unstable-2026-02-18";
 
   src = fetchFromGitHub {
     owner = "mmatyas";
     repo = "supermariowar";
-    rev = "71383b07b99a52b57be79cf371ab718337365019";
-    hash = "sha256-PjweE8cGAp8V4LY0/6QzLekQ80Q1qbwDiiSzDirA29s=";
+    rev = "15db68afc814e393a5af631f0860d77dc5b8cb30";
+    hash = "sha256-5gvI8Udx7VKsdBsZuq+A6UpC1uqCfTv0k7vQDI0VSro=";
     fetchSubmodules = true;
   };
 
