From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/28] rPackages.maczic: fix hash
Date: Mon, 25 May 2026 00:23:13 +0000
Message-ID: <523821.patch.513d50ef4a1b@nixpkgs.nixlore.dev>
In-Reply-To: <523821@nixpkgs.nixlore.dev>
References: <523821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523821/commits/513d50ef4a1b0ca130c617498a5db76a5fa7735b
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json
index b32003739c53..a8c0a19c9b67 100644
--- a/pkgs/development/r-modules/cran-packages.json
+++ b/pkgs/development/r-modules/cran-packages.json
@@ -89836,7 +89836,7 @@
     "maczic": {
       "name": "maczic",
       "version": "1.1.0",
-      "sha256": "0h79vhwcidrpr9xgx5iix81jsqbdipn912imy4c2wwa7vjcssmmh",
+      "sha256": "0ij0wd34pfsvmpxygncnjcvfki7g8kl03di3ymcjlpjyykwj2i0n",
       "depends": ["BB", "MASS", "emplik", "mathjaxr", "mediation", "pscl", "sandwich", "survival"]
     },
     "mada": {
