From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] rPackages.sjSDM: fix hash
Date: Tue, 02 Jun 2026 14:28:29 +0000
Message-ID: <527156.patch.1d7a5c4a40ab@nixpkgs.nixlore.dev>
In-Reply-To: <527156@nixpkgs.nixlore.dev>
References: <527156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527156/commits/1d7a5c4a40ab67955984905541139256ad25a062
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json
index 29c1131a2ca1..97c27794b83d 100644
--- a/pkgs/development/r-modules/cran-packages.json
+++ b/pkgs/development/r-modules/cran-packages.json
@@ -125110,7 +125110,7 @@
     "sjSDM": {
       "name": "sjSDM",
       "version": "1.0.7",
-      "sha256": "1jx24w0rga63vfz6jkym48kzbd27ix64kk830d1kbmpradr1xgwl",
+      "sha256": "0h88z6z072b57l2z55c81wkwry511cbff9brsjs5bya7sjihy10v",
       "depends": ["Metrics", "abind", "beeswarm", "checkmate", "cli", "crayon", "ggplot2", "mathjaxr", "mgcv", "mvtnorm", "qgam", "reticulate", "rstudioapi", "scales", "viridis"]
     },
     "sjdbc": {
