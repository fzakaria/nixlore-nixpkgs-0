From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boost*: convert all sha256 to hash in all fetchers
Date: Thu, 15 Oct 2026 13:29:48 +0000
Message-ID: <574459.patch.169d86e05aa1@nixpkgs.nixlore.dev>
In-Reply-To: <574459@nixpkgs.nixlore.dev>
References: <574459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574459/commits/169d86e05aa1cced6608638e7b99a2d6e1546e1c
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/boost/1.78.nix    | 2 +-
 pkgs/development/libraries/boost/1.79.nix    | 2 +-
 pkgs/development/libraries/boost/1.80.nix    | 2 +-
 pkgs/development/libraries/boost/1.81.nix    | 2 +-
 pkgs/development/libraries/boost/1.82.nix    | 2 +-
 pkgs/development/libraries/boost/1.83.nix    | 2 +-
 pkgs/development/libraries/boost/1.86.nix    | 2 +-
 pkgs/development/libraries/boost/1.87.nix    | 2 +-
 pkgs/development/libraries/boost/1.88.nix    | 2 +-
 pkgs/development/libraries/boost/1.89.nix    | 2 +-
 pkgs/development/libraries/boost/1.90.nix    | 2 +-
 pkgs/development/libraries/boost/1.91.nix    | 2 +-
 pkgs/development/libraries/boost/1.92.nix    | 2 +-
 pkgs/development/libraries/boost/generic.nix | 6 +++---
 14 files changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/libraries/boost/1.78.nix b/pkgs/development/libraries/boost/1.78.nix
index 3e95cf95a5ea..75e68e4124aa 100644
--- a/pkgs/development/libraries/boost/1.78.nix
+++ b/pkgs/development/libraries/boost/1.78.nix
@@ -13,7 +13,7 @@ callPackage ./generic.nix (
         }.tar.bz2"
       ];
       # SHA256 from http://www.boost.org/users/history/version_1_78_0.html
-      sha256 = "8681f175d4bdb26c52222665793eef08490d7758529330f98d3b29dd0735bccc";
+      hash = "sha256-hoHxddS9smxSIiZleT7vCEkNd1hSkzD5jTsp3Qc1vMw=";
     };
   }
 )
diff --git a/pkgs/development/libraries/boost/1.79.nix b/pkgs/development/libraries/boost/1.79.nix
index c9bbce8f40b7..d74bc9cc1ac4 100644
--- a/pkgs/development/libraries/boost/1.79.nix
+++ b/pkgs/development/libraries/boost/1.79.nix
@@ -13,7 +13,7 @@ callPackage ./generic.nix (
         }.tar.bz2"
       ];
       # SHA256 from http://www.boost.org/users/history/version_1_79_0.html
-      sha256 = "475d589d51a7f8b3ba2ba4eda022b170e562ca3b760ee922c146b6c65856ef39";
+      hash = "sha256-R11YnVGn+LO6K6TtoCKxcOViyjt2DukiwUa2xlhW7zk=";
     };
   }
 )
diff --git a/pkgs/development/libraries/boost/1.80.nix b/pkgs/development/libraries/boost/1.80.nix
index 46376b14d572..184ee34704cb 100644
--- a/pkgs/development/libraries/boost/1.80.nix
+++ b/pkgs/development/libraries/boost/1.80.nix
@@ -13,7 +13,7 @@ callPackage ./generic.nix (
         }.tar.bz2"
       ];
       # SHA256 from http://www.boost.org/users/history/version_1_80_0.html
-      sha256 = "1e19565d82e43bc59209a168f5ac899d3ba471d55c7610c677d4ccf2c9c500c0";
+      hash = "sha256-HhlWXYLkO8WSCaFo9ayJnTukcdVcdhDGd9TM8snFAMA=";
     };
   }
 )
diff --git a/pkgs/development/libraries/boost/1.81.nix b/pkgs/development/libraries/boost/1.81.nix
index bbbe0d757d8d..013367d2c02c 100644
--- a/pkgs/development/libraries/boost/1.81.nix
+++ b/pkgs/development/libraries/boost/1.81.nix
@@ -13,7 +13,7 @@ callPackage ./generic.nix (
         }.tar.bz2"
       ];
       # SHA256 from http://www.boost.org/users/history/version_1_81_0.html
-      sha256 = "71feeed900fbccca04a3b4f2f84a7c217186f28a940ed8b7ed4725986baf99fa";
+      hash = "sha256-cf7u2QD7zMoEo7Ty+Ep8IXGG8oqUDti37UclmGuvmfo=";
     };
   }
 )
diff --git a/pkgs/development/libraries/boost/1.82.nix b/pkgs/development/libraries/boost/1.82.nix
index 6da7d3729b48..16ff5d080046 100644
--- a/pkgs/development/libraries/boost/1.82.nix
+++ b/pkgs/development/libraries/boost/1.82.nix
@@ -13,7 +13,7 @@ callPackage ./generic.nix (
         }.tar.bz2"
       ];
       # SHA256 from http://www.boost.org/users/history/version_1_82_0.html
-      sha256 = "a6e1ab9b0860e6a2881dd7b21fe9f737a095e5f33a3a874afc6a345228597ee6";
+      hash = "sha256-puGrmwhg5qKIHdeyH+n3N6CV5fM6OodK/Go0UihZfuY=";
     };
   }
 )
diff --git a/pkgs/development/libraries/boost/1.83.nix b/pkgs/development/libraries/boost/1.83.nix
index 3be405276644..e60af6bbc81f 100644
--- a/pkgs/development/libraries/boost/1.83.nix
+++ b/pkgs/development/libraries/boost/1.83.nix
@@ -13,7 +13,7 @@ callPackage ./generic.nix (
         }.tar.bz2"
       ];
       # SHA256 from http://www.boost.org/users/history/version_1_83_0.html
-      sha256 = "6478edfe2f3305127cffe8caf73ea0176c53769f4bf1585be237eb30798c3b8e";
+      hash = "sha256-ZHjt/i8zBRJ8/+jK9z6gF2xTdp9L8Vhb4jfrMHmMO44=";
     };
   }
 )
diff --git a/pkgs/development/libraries/boost/1.86.nix b/pkgs/development/libraries/boost/1.86.nix
index a29f3ecf785f..3e3f778faefe 100644
--- a/pkgs/development/libraries/boost/1.86.nix
+++ b/pkgs/development/libraries/boost/1.86.nix
@@ -13,7 +13,7 @@ callPackage ./generic.nix (
         }.tar.bz2"
       ];
       # SHA256 from http://www.boost.org/users/history/version_1_86_0.html
-      sha256 = "1bed88e40401b2cb7a1f76d4bab499e352fa4d0c5f31c0dbae64e24d34d7513b";
+      hash = "sha256-G+2I5AQBsst6H3bUurSZ41L6TQxfMcDbrmTiTTTXUTs=";
     };
   }
 )
diff --git a/pkgs/development/libraries/boost/1.87.nix b/pkgs/development/libraries/boost/1.87.nix
index 0e0db3418496..e025f133300c 100644
--- a/pkgs/development/libraries/boost/1.87.nix
+++ b/pkgs/development/libraries/boost/1.87.nix
@@ -13,7 +13,7 @@ callPackage ./generic.nix (
         }.tar.bz2"
       ];
       # SHA256 from http://www.boost.org/users/history/version_1_87_0.html
-      sha256 = "af57be25cb4c4f4b413ed692fe378affb4352ea50fbe294a11ef548f4d527d89";
+      hash = "sha256-r1e+JctMT0tBPtaS/jeK/7Q1LqUPvilKEe9Uj01SfYk=";
     };
   }
 )
diff --git a/pkgs/development/libraries/boost/1.88.nix b/pkgs/development/libraries/boost/1.88.nix
index d261ba812166..d23d7c1c0947 100644
--- a/pkgs/development/libraries/boost/1.88.nix
+++ b/pkgs/development/libraries/boost/1.88.nix
@@ -13,7 +13,7 @@ callPackage ./generic.nix (
         }.tar.bz2"
       ];
       # SHA256 from http://www.boost.org/users/history/version_1_88_0.html
-      sha256 = "46d9d2c06637b219270877c9e16155cbd015b6dc84349af064c088e9b5b12f7b";
+      hash = "sha256-RtnSwGY3shknCHfJ4WFVy9AVttyENJrwZMCI6bWxL3s=";
     };
   }
 )
diff --git a/pkgs/development/libraries/boost/1.89.nix b/pkgs/development/libraries/boost/1.89.nix
index 4a6611faa3af..a0530433748c 100644
--- a/pkgs/development/libraries/boost/1.89.nix
+++ b/pkgs/development/libraries/boost/1.89.nix
@@ -13,7 +13,7 @@ callPackage ./generic.nix (
         }.tar.bz2"
       ];
       # SHA256 from http://www.boost.org/users/history/version_1_89_0.html
-      sha256 = "85a33fa22621b4f314f8e85e1a5e2a9363d22e4f4992925d4bb3bc631b5a0c7a";
+      hash = "sha256-haM/oiYhtPMU+OheGl4qk2PSLk9JkpJdS7O8YxtaDHo=";
     };
   }
 )
diff --git a/pkgs/development/libraries/boost/1.90.nix b/pkgs/development/libraries/boost/1.90.nix
index 27069ab5ae0b..4bdd2b8044d5 100644
--- a/pkgs/development/libraries/boost/1.90.nix
+++ b/pkgs/development/libraries/boost/1.90.nix
@@ -13,7 +13,7 @@ callPackage ./generic.nix (
         }.tar.bz2"
       ];
       # SHA256 from http://www.boost.org/users/history/version_1_90_0.html
-      sha256 = "49551aff3b22cbc5c5a9ed3dbc92f0e23ea50a0f7325b0d198b705e8ee3fc305";
+      hash = "sha256-SVUa/zsiy8XFqe09vJLw4j6lCg9zJbDRmLcF6O4/wwU=";
     };
   }
 )
diff --git a/pkgs/development/libraries/boost/1.91.nix b/pkgs/development/libraries/boost/1.91.nix
index 6a0587e5cc38..ec63d68661a5 100644
--- a/pkgs/development/libraries/boost/1.91.nix
+++ b/pkgs/development/libraries/boost/1.91.nix
@@ -20,7 +20,7 @@ callPackage ./generic.nix (
           # "mirror://sourceforge/boost/boost_${underVersion}.tar.bz2" 1.91.0.beta1 is available, but not 1.91.0
         ];
         # SHA256 from https://www.boost.org/releases/1.91.0/
-        sha256 = "de5e6b0e4913395c6bdfa90537febd9028ea4c0735d2cdb0cd9b45d5f51264f5";
+        hash = "sha256-3l5rDkkTOVxr36kFN/69kCjqTAc10s2wzZtF1fUSZPU=";
       };
   }
 )
diff --git a/pkgs/development/libraries/boost/1.92.nix b/pkgs/development/libraries/boost/1.92.nix
index 920ea70f4bd2..cb1e4e7edfdf 100644
--- a/pkgs/development/libraries/boost/1.92.nix
+++ b/pkgs/development/libraries/boost/1.92.nix
@@ -20,7 +20,7 @@ callPackage ./generic.nix (
           "mirror://sourceforge/boost/boost_${underVersion}.tar.bz2"
         ];
         # SHA256 from https://www.boost.org/releases/1.92.0/
-        sha256 = "5c1d40cb8e19adbf740a4ec2da35b3e58f3f5804b1dce44deb53df72193cbc6c";
+        hash = "sha256-XB1Ay44Zrb90Ck7C2jWz5Y8/WASx3ORN61Pfchk8vGw=";
       };
   }
 )
diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index 47585b4a0515..64f1b5da3df8 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -177,7 +177,7 @@ stdenv.mkDerivation {
       (fetchpatch {
         url = "https://github.com/boostorg/thread/commit/49ccf9c30a0ca556873dbf64b12b0d741d1b3e66.patch";
         relative = "include";
-        sha256 = "sha256-O1dH8H1kPZvj4ol47TvlW7+MIejy7uggcIOnZ2t8/UI=";
+        hash = "sha256-O1dH8H1kPZvj4ol47TvlW7+MIejy7uggcIOnZ2t8/UI=";
       })
     ]
 
@@ -185,14 +185,14 @@ stdenv.mkDerivation {
     ++ lib.optional (version == "1.77.0") (fetchpatch {
       url = "https://github.com/boostorg/math/commit/7d482f6ebc356e6ec455ccb5f51a23971bf6ce5b.patch";
       relative = "include";
-      sha256 = "sha256-KlmIbixcds6GyKYt1fx5BxDIrU7msrgDdYo9Va/KJR4=";
+      hash = "sha256-KlmIbixcds6GyKYt1fx5BxDIrU7msrgDdYo9Va/KJR4=";
     })
     # Fixes ABI detection
     ++ lib.optional (version == "1.83.0") (fetchpatch {
       url = "https://github.com/boostorg/context/commit/6fa6d5c50d120e69b2d8a1c0d2256ee933e94b3b.patch";
       stripLen = 1;
       extraPrefix = "libs/context/";
-      sha256 = "sha256-bCfLL7bD1Rn4Ie/P3X+nIcgTkbXdCX6FW7B9lHsmVW8=";
+      hash = "sha256-bCfLL7bD1Rn4Ie/P3X+nIcgTkbXdCX6FW7B9lHsmVW8=";
     })
     # Backports https://github.com/boostorg/context/pull/331, which prevents
     # an optimisation that breaks coroutine migration between threads.
