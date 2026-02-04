From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supermariowar: 2024-unstable-2025-06-18 -> 2024-unstable-2026-01-31
Date: Wed, 04 Feb 2026 19:45:35 +0000
Message-ID: <487028.patch.9896b7c35f05@nixpkgs.nixlore.dev>
In-Reply-To: <487028@nixpkgs.nixlore.dev>
References: <487028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487028/commits/9896b7c35f051956facb8f66f368c5de328831bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supermariowar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/supermariowar/package.nix b/pkgs/by-name/su/supermariowar/package.nix
index 507b94324f89..f3d66d87d185 100644
--- a/pkgs/by-name/su/supermariowar/package.nix
+++ b/pkgs/by-name/su/supermariowar/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "supermariowar";
-  version = "2024-unstable-2025-06-18";
+  version = "2024-unstable-2026-01-31";
 
   src = fetchFromGitHub {
     owner = "mmatyas";
     repo = "supermariowar";
-    rev = "71383b07b99a52b57be79cf371ab718337365019";
-    hash = "sha256-PjweE8cGAp8V4LY0/6QzLekQ80Q1qbwDiiSzDirA29s=";
+    rev = "356efb5b3ac298bae33e9a00ded6ba5de29a8f52";
+    hash = "sha256-gvQztcgC9Cp177UwiXgdaVVJy+8eUFQ9ueT9AdUTxC8=";
     fetchSubmodules = true;
   };
 
