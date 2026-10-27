From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kolla: 21.0.0 -> 23.0.0
Date: Tue, 27 Oct 2026 02:14:17 +0000
Message-ID: <579488.patch.e0698cb9002c@nixpkgs.nixlore.dev>
In-Reply-To: <579488@nixpkgs.nixlore.dev>
References: <579488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579488/commits/e0698cb9002ca245cf23e4305070fe482e497d07
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kolla/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/kolla/package.nix b/pkgs/by-name/ko/kolla/package.nix
index 4e491bae313e..a7c5f469fe14 100644
--- a/pkgs/by-name/ko/kolla/package.nix
+++ b/pkgs/by-name/ko/kolla/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "kolla";
-  version = "21.0.0";
+  version = "23.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "kolla";
     tag = finalAttrs.version;
-    hash = "sha256-wbVaPIvn4jPcb+h5yKhLDmvT6/widfSX2iV+2KNW8pM=";
+    hash = "sha256-UOYTDdT7aJUbzwYkmUOsHNid0CUGu+LrHomDPQQDRIQ=";
   };
 
   postPatch = ''
