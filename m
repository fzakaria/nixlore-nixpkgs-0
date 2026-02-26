From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supermariowar: 2024-unstable-2025-06-18 -> 2025-unstable-2026-02-23
Date: Thu, 26 Feb 2026 17:55:11 +0000
Message-ID: <494442.patch.94e640c86913@nixpkgs.nixlore.dev>
In-Reply-To: <494442@nixpkgs.nixlore.dev>
References: <494442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494442/commits/94e640c86913f907d650a7a5b42e23b78b55da2c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supermariowar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/supermariowar/package.nix b/pkgs/by-name/su/supermariowar/package.nix
index 507b94324f89..b469eb34e0ba 100644
--- a/pkgs/by-name/su/supermariowar/package.nix
+++ b/pkgs/by-name/su/supermariowar/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "supermariowar";
-  version = "2024-unstable-2025-06-18";
+  version = "2025-unstable-2026-02-23";
 
   src = fetchFromGitHub {
     owner = "mmatyas";
     repo = "supermariowar";
-    rev = "71383b07b99a52b57be79cf371ab718337365019";
-    hash = "sha256-PjweE8cGAp8V4LY0/6QzLekQ80Q1qbwDiiSzDirA29s=";
+    rev = "7252b2c81804d0ca54da322314da95d5a7652535";
+    hash = "sha256-57HoR/bG5z4+2WKbvmiJM3nCd1s3n/5yXAiLwin5lgE=";
     fetchSubmodules = true;
   };
 
