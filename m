From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kitops: 1.15.0 -> 1.16.0
Date: Wed, 30 Sep 2026 01:45:25 +0000
Message-ID: <568454.patch.756725c6b7d9@nixpkgs.nixlore.dev>
In-Reply-To: <568454@nixpkgs.nixlore.dev>
References: <568454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568454/commits/756725c6b7d91de548f1d233a1ed7ec538268730
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kitops/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kitops/package.nix b/pkgs/by-name/ki/kitops/package.nix
index b278e420f683..79461b6f11d8 100644
--- a/pkgs/by-name/ki/kitops/package.nix
+++ b/pkgs/by-name/ki/kitops/package.nix
@@ -8,16 +8,16 @@
 buildGoModule (finalAttrs: {
   __structuredAttrs = true;
   pname = "kitops";
-  version = "1.15.0";
+  version = "1.16.0";
 
   src = fetchFromGitHub {
     owner = "kitops-ml";
     repo = "kitops";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ySn91TIkWOd3myjcscmcN0jhbjp0mAYm9R2nG0bnTVo=";
+    hash = "sha256-YunOq5loW+fmfWKPHZDWIpsQjrMJRs66zF1+w0iJz9I=";
   };
 
-  vendorHash = "sha256-lT1xSuwEZMVjy18pQSuqybfgULyagJX4hCWUYdNrQ8M=";
+  vendorHash = "sha256-zSAB58nR7cFbYzFHoaq4CJdzmHbxLtyGSpQ8U/Pjcn8=";
 
   subPackages = [ "." ];
 
