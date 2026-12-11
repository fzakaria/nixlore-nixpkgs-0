From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-vaapi-driver: 2.4.5 -> 2.4.6
Date: Fri, 11 Dec 2026 07:59:13 +0000
Message-ID: <600664.patch.5228be4b03ba@nixpkgs.nixlore.dev>
In-Reply-To: <600664@nixpkgs.nixlore.dev>
References: <600664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600664/commits/5228be4b03bab38d10dde577f97bba17b8628a45
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-vaapi-driver/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/intel-vaapi-driver/package.nix b/pkgs/by-name/in/intel-vaapi-driver/package.nix
index ab09fdabff43..ef35512ca753 100644
--- a/pkgs/by-name/in/intel-vaapi-driver/package.nix
+++ b/pkgs/by-name/in/intel-vaapi-driver/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "intel-vaapi-driver";
-  version = "2.4.5";
+  version = "2.4.6";
 
   src = fetchFromGitHub {
     owner = "irql-notlessorequal";
     repo = "intel-vaapi-driver";
     tag = finalAttrs.version;
-    hash = "sha256-exQBA42jCmwybE7WIfF83cjmzBdtluDzUtOdqt49HSg=";
+    hash = "sha256-4XzS6p/aUIdkhmQEvr7MQXun254YntUVGk3sXdLuCGU=";
   };
 
   # Set the correct install path:
