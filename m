From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vunnel: 0.68.0 -> 0.69.0
Date: Thu, 10 Dec 2026 23:33:19 +0000
Message-ID: <600554.patch.47e49ad38064@nixpkgs.nixlore.dev>
In-Reply-To: <600554@nixpkgs.nixlore.dev>
References: <600554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600554/commits/47e49ad380640e99ce6e180feefacffe5243ce2c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vunnel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vu/vunnel/package.nix b/pkgs/by-name/vu/vunnel/package.nix
index 43c9f43633b9..0f0d5c320005 100644
--- a/pkgs/by-name/vu/vunnel/package.nix
+++ b/pkgs/by-name/vu/vunnel/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "vunnel";
-  version = "0.68.0";
+  version = "0.69.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anchore";
     repo = "vunnel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-osNF3BH1T4VGmDuJ+m/zkmET+REp1LcoScZYw/Mh+lg=";
+    hash = "sha256-czPMG7aFHHmkIb3Mk+nhC2KXmEQ2nDMuNG9KLVogjro=";
     leaveDotGit = true;
   };
 
