From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kitops: 1.16.0 -> 1.17.0
Date: Fri, 06 Nov 2026 23:49:56 +0000
Message-ID: <584205.patch.0361efdf140d@nixpkgs.nixlore.dev>
In-Reply-To: <584205@nixpkgs.nixlore.dev>
References: <584205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584205/commits/0361efdf140d9bda18319027d50c56abe7585455
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kitops/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kitops/package.nix b/pkgs/by-name/ki/kitops/package.nix
index 79461b6f11d8..457a57ce6107 100644
--- a/pkgs/by-name/ki/kitops/package.nix
+++ b/pkgs/by-name/ki/kitops/package.nix
@@ -8,16 +8,16 @@
 buildGoModule (finalAttrs: {
   __structuredAttrs = true;
   pname = "kitops";
-  version = "1.16.0";
+  version = "1.17.0";
 
   src = fetchFromGitHub {
     owner = "kitops-ml";
     repo = "kitops";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YunOq5loW+fmfWKPHZDWIpsQjrMJRs66zF1+w0iJz9I=";
+    hash = "sha256-0zOjheg7ZJwhhlxyVR7k4DzL1smKUd3NHYmIvNfKqvI=";
   };
 
-  vendorHash = "sha256-zSAB58nR7cFbYzFHoaq4CJdzmHbxLtyGSpQ8U/Pjcn8=";
+  vendorHash = "sha256-OzgpGWczXA2dQiAEOoMAOFmGLhEfZo0vd83Gh1ZEdtQ=";
 
   subPackages = [ "." ];
 
