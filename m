From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supermariowar: 2024-unstable-2025-06-18 -> 2025-unstable-2026-03-14
Date: Sun, 15 Mar 2026 02:36:09 +0000
Message-ID: <499968.patch.787e769a02af@nixpkgs.nixlore.dev>
In-Reply-To: <499968@nixpkgs.nixlore.dev>
References: <499968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499968/commits/787e769a02afa5fcf3cde3c793e69755f23b364d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supermariowar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/supermariowar/package.nix b/pkgs/by-name/su/supermariowar/package.nix
index 507b94324f89..0bf25a6f1c97 100644
--- a/pkgs/by-name/su/supermariowar/package.nix
+++ b/pkgs/by-name/su/supermariowar/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "supermariowar";
-  version = "2024-unstable-2025-06-18";
+  version = "2025-unstable-2026-03-14";
 
   src = fetchFromGitHub {
     owner = "mmatyas";
     repo = "supermariowar";
-    rev = "71383b07b99a52b57be79cf371ab718337365019";
-    hash = "sha256-PjweE8cGAp8V4LY0/6QzLekQ80Q1qbwDiiSzDirA29s=";
+    rev = "8ba5b2fab06deee9823931286dc0e26f54941833";
+    hash = "sha256-IVvg5oUCsrRZvCLXaRM++tK7GyiWdlAc82AZaPo0PKQ=";
     fetchSubmodules = true;
   };
 
