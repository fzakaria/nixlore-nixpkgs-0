From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ripplerx: 1.5.18 -> 1.5.19
Date: Fri, 19 Jun 2026 04:43:35 +0000
Message-ID: <533184.patch.4346906da4f3@nixpkgs.nixlore.dev>
In-Reply-To: <533184@nixpkgs.nixlore.dev>
References: <533184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533184/commits/4346906da4f331f4e00ca16d0508181a9809b6a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ripplerx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/ripplerx/package.nix b/pkgs/by-name/ri/ripplerx/package.nix
index 78dac04e448b..ca0a7865b266 100644
--- a/pkgs/by-name/ri/ripplerx/package.nix
+++ b/pkgs/by-name/ri/ripplerx/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ripplerx";
-  version = "1.5.18";
+  version = "1.5.19";
 
   src = fetchFromGitHub {
     owner = "tiagolr";
     repo = "ripplerx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lHLAJ8eCmn/WFYxGl/zIq8a2xPKqzpB7tilffJcXhM4=";
+    hash = "sha256-YcrBJu7vLh8KZkds6OA48nhOHtZjRymxGrNmh7yTIxc=";
     fetchSubmodules = true;
   };
 
