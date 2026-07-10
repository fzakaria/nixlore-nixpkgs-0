From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] rPackages.GPBayes: add comment
Date: Fri, 10 Jul 2026 20:13:13 +0000
Message-ID: <540492.patch.63878069b377@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/63878069b3775e8e53fa37b643114f8874055b70
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index c00d12bc5ed3..2248fb95c4b7 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -424,7 +424,7 @@ let
     ChemmineOB = [ pkgs.pkg-config ];
     CytoML = [ pkgs.libxml2 ]; # for xml2-config
     GLAD = [ pkgs.gsl ]; # for gsl-config
-    GPBayes = [ pkgs.gsl ];
+    GPBayes = [ pkgs.gsl ]; # for gsl-config
     GeneralizedWendland = [ pkgs.gsl ];
     HiCParser = [ pkgs.zlib ];
     HiCseg = [ pkgs.gsl ];
