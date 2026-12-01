From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sage: revise mirrors
Date: Tue, 01 Dec 2026 02:46:05 +0000
Message-ID: <595915.patch.0741063740c1@nixpkgs.nixlore.dev>
In-Reply-To: <595915@nixpkgs.nixlore.dev>
References: <595915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595915/commits/0741063740c17b5f7893d6a5f92089f68be7a62d
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/mirrors.nix | 31 +++++++++++++++----------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
index 282eb60f863c..7557110e2a93 100644
--- a/pkgs/build-support/fetchurl/mirrors.nix
+++ b/pkgs/build-support/fetchurl/mirrors.nix
@@ -199,44 +199,51 @@
   # Sage mirrors (https://www.sagemath.org/mirrors.html)
   sageupstream = [
     # Africa (HTTPS)
-    "https://sagemath.mirror.ac.za/spkg/upstream/"
+    "https://mirror.marwan.ma/sage/spkg/upstream/"
     "https://mirror.ufs.ac.za/sagemath/spkg/upstream/"
 
     # America, North (HTTPS)
     "https://mirrors.mit.edu/sage/spkg/upstream/"
     "https://mirrors.xmission.com/sage/spkg/upstream/"
+    "https://mirror.rcg.sfu.ca/mirror/sage/spkg/upstream/"
+    "https://mirror.csclub.uwaterloo.ca/sage/spkg/upstream/"
+
+    # America, South (HTTPS)
+    "https://sagemath.c3sl.ufpr.br/spkg/upstream/"
+    "https://linorg.usp.br/sage/spkg/upstream/"
 
     # Asia (HTTPS)
-    "https://mirrors.tuna.tsinghua.edu.cn/sagemath/spkg/upstream/"
+    "https://mirrors.aliyun.com/sagemath/spkg/upstream/"
+    "https://mirrors.aliyun.com/sagemath/spkg/upstream/"
     "https://mirrors.ustc.edu.cn/sagemath/spkg/upstream/"
-    "http://ftp.tsukuba.wide.ad.jp/software/sage/spkg/upstream/"
     "https://ftp.yz.yamagata-u.ac.jp/pub/math/sage/spkg/upstream/"
-    "https://mirror.yandex.ru/mirrors/sage.math.washington.edu/spkg/upstream/"
+    "https://mirrors.nju.edu.cn/sagemath/index.html"
 
     # Australia (HTTPS)
     "https://mirror.aarnet.edu.au/pub/sage/spkg/upstream/"
 
     # Europe (HTTPS)
+    "https://fosszone.csd.auth.gr/sagemath/spkg/upstream/"
     "https://sage.mirror.garr.it/mirrors/sage/spkg/upstream/"
+    "https://mirror.koddos.net/sagemath/spkg/upstream/"
+    "https://mirror.lyrahosting.com/sagemath/spkg/upstream/"
+    "https://mirror.metanet.ch/sage/spkg/upstream/"
+    "https://www.mirrorservice.org/sites/www.sagemath.org/spkg/upstream/"
+    "https://ftp.rediris.es/mirror/sagemath/spkg/upstream/"
+    "https://mirrors.up.pt/pub/sage/spkg/upstream/"
     "https://www-ftp.lip6.fr/pub/math/sagemath/spkg/upstream/"
+    "https://mirror.yandex.ru/mirrors/sage.math.washington.edu/spkg/upstream/"
+    "https://mirror.dogado.de/sage/spkg/upstream/"
 
     # Africa (non-HTTPS)
     "ftp://ftp.sun.ac.za/pub/mirrors/www.sagemath.org/spkg/upstream/"
 
-    # America, North (non-HTTPS)
-    "http://www.cecm.sfu.ca/sage/spkg/upstream/"
-
-    # America, South (non-HTTPS)
-    "http://sagemath.c3sl.ufpr.br/spkg/upstream/"
-    "http://linorg.usp.br/sage/spkg/upstream"
-
     # Asia (non-HTTPS)
     "http://ftp.kaist.ac.kr/sage/spkg/upstream/"
     "http://ftp.riken.jp/sagemath/spkg/upstream/"
 
     # Europe (non-HTTPS)
     "http://mirrors.fe.up.pt/pub/sage/spkg/upstream/"
-    "http://ftp.ntua.gr/pub/sagemath/spkg/upstream/"
   ];
 
   # SAMBA
