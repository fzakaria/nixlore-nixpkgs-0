From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-json: 1.9.3 -> 1.9.19
Date: Thu, 13 Aug 2026 01:40:08 +0000
Message-ID: <552088.patch.054012f636c3@nixpkgs.nixlore.dev>
In-Reply-To: <552088@nixpkgs.nixlore.dev>
References: <552088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552088/commits/054012f636c3c79d7f63618d66a5b88f059da144
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coc-json/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/coc-json/package.nix b/pkgs/by-name/co/coc-json/package.nix
index 30fa16b8dc69..bc64e1d4f49b 100644
--- a/pkgs/by-name/co/coc-json/package.nix
+++ b/pkgs/by-name/co/coc-json/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "coc-json";
-  version = "1.9.3";
+  version = "1.9.19";
 
   src = fetchFromGitHub {
     owner = "neoclide";
     repo = "coc-json";
     tag = finalAttrs.version;
-    hash = "sha256-iYGhjU9qaRh7Jlc/LLbZIvfPsJR+2FMy2L3weVn2rFA=";
+    hash = "sha256-4wo821fApoDtgBGQBh+wDtO32l24yAT1ejxP7ASMVnk=";
   };
 
-  npmDepsHash = "sha256-ois2uyIrF8dRgSGt5NhjYoWw8OqFPRmlG5y952boj1Y=";
+  npmDepsHash = "sha256-+ZNpOlSQY2ALRaYB7BSZF7h/3jKgey1hQG707Ff8FCU=";
 
   npmBuildScript = "prepare";
 
