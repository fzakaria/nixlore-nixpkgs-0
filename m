From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] rPackages.NCFP: fix hash
Date: Tue, 02 Jun 2026 14:28:19 +0000
Message-ID: <527156.patch.80cfb6fe5739@nixpkgs.nixlore.dev>
In-Reply-To: <527156@nixpkgs.nixlore.dev>
References: <527156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527156/commits/80cfb6fe573914a9b10907bb5a85d7174c9f782b
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json
index 61d5ec8a5bef..2b5d21707e66 100644
--- a/pkgs/development/r-modules/cran-packages.json
+++ b/pkgs/development/r-modules/cran-packages.json
@@ -23068,7 +23068,7 @@
     "NFCP": {
       "name": "NFCP",
       "version": "1.2.2",
-      "sha256": "07wxxmcvclygid88cxl0raphmc858h92dfq7gacq9gvkdcrcn022",
+      "sha256": "15ir7xfq1b0f8idn33sgc5r1g00vdaj8i3jl4bgw2mc9bcsivxw2",
       "depends": ["FKF_SP", "LSMRealOptions", "MASS", "Rdpack", "mathjaxr", "numDeriv", "rgenoud"]
     },
     "NFLSimulatoR": {
