From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nwg-look: 1.1.2 -> 1.2.0
Date: Tue, 13 Oct 2026 04:43:01 +0000
Message-ID: <573486.patch.f45d391d3dda@nixpkgs.nixlore.dev>
In-Reply-To: <573486@nixpkgs.nixlore.dev>
References: <573486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573486/commits/f45d391d3dda445edca27ea4c7042f4ad896e5cb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nw/nwg-look/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nw/nwg-look/package.nix b/pkgs/by-name/nw/nwg-look/package.nix
index a934c7555333..661e7f472a0b 100644
--- a/pkgs/by-name/nw/nwg-look/package.nix
+++ b/pkgs/by-name/nw/nwg-look/package.nix
@@ -14,16 +14,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "nwg-look";
-  version = "1.1.2";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "nwg-piotr";
     repo = "nwg-look";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-a/e1IjkNVtPBNZyXFYWwwe0Zl8eUDPts+oRKapTu328=";
+    hash = "sha256-g7lc+z6aCJ1yd5B4qG1yoIUp5n9ln+orv9Eo0M6Q18M=";
   };
 
-  vendorHash = "sha256-cJTs/tlyF7bcRdkVSepcIQiVJLdZy47GzEi17mSQDmw=";
+  vendorHash = "sha256-Ef3WqmdzwyydeN0A98nN57NvKeDOgv0wMs//KA/FODo=";
 
   ldflags = [
     "-s"
